const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());
// Request Logger
app.use((req, res, next) => {
  console.log(`[${new Date().toISOString()}] ${req.method} ${req.url}`);
  next();
});

// Database Connection
mongoose.connect(process.env.MONGODB_URI, { useNewUrlParser: true, useUnifiedTopology: true })
  .then(async () => {
    console.log('MongoDB Connected');
    // Seed Admin
    const seedAdmin = require('./scripts/seedAdmin');
    await seedAdmin();
    // Seed Curriculum (Hierarchical Skills)
    const seedCurriculum = require('./scripts/seedCurriculum');
    await seedCurriculum();
  })
  .catch(err => console.log(err));

// Routes
app.get('/', (req, res) => {
  res.send('Train Smart Backend is Running');
});

// Serve static files from uploads
app.use('/uploads', express.static('uploads'));

// API Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/admin', require('./routes/admin'));
app.use('/api/tutor', require('./routes/tutor'));

// Get All Skills
const Skill = require('./models/Skill');
app.get('/api/skills', async (req, res) => {
  try {
    const skills = await Skill.find();

    // Transform to match Flutter Entity if needed (or ensure Flutter matches DB)
    // The DB has "steps", Flutter expects "steps". 
    // DB has "cv_tracking_logic", Flutter expects it.
    // It should map directly if names match.

    res.json(skills);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.get('/api/skills/:id', async (req, res) => {
  try {
    const skill = await Skill.findOne({ skill_id: req.params.id });
    if (!skill) return res.status(404).json({ message: 'Skill not found' });
    res.json(skill);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Video Upload Configuration
const multer = require('multer');
const upload = multer({ dest: 'uploads/' });
const axios = require('axios');
const fs = require('fs');
const FormData = require('form-data');

// Analyze Gameplay Endpoint
app.post('/api/analyze', upload.single('file'), async (req, res) => {
  try {
    if (!req.file) {
      return res.status(400).json({ message: 'No video file uploaded' });
    }

    const videoPath = req.file.path;
    const skillLogicId = req.body.skill_logic_id || 'default';

    // Forward to AI Engine (Python FastAPI)
    const formData = new FormData();
    formData.append('file', fs.createReadStream(videoPath));

    // Note: localhost:8000 might work, or use 127.0.0.1
    const aiResponse = await axios.post(`http://localhost:8000/analyze/gameplay?skill_logic_id=${skillLogicId}`, formData, {
      headers: {
        ...formData.getHeaders(),
      },
    });

    // Cleanup uploaded file
    fs.unlinkSync(videoPath);

    // Return AI result to Mobile App
    res.json(aiResponse.data);

  } catch (err) {
    console.error('AI Analysis Error:', err.message);
    if (req.file && fs.existsSync(req.file.path)) {
      fs.unlinkSync(req.file.path);
    }
    res.status(500).json({ message: 'Analysis failed', error: err.message });
  }
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
