const express = require('express');
const router = express.Router();
const multer = require('multer');
const path = require('path');
const axios = require('axios');
const fs = require('fs');

// Video Upload for Analysis
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        const dir = 'uploads/analysis';
        if (!fs.existsSync(dir)) {
            fs.mkdirSync(dir, { recursive: true });
        }
        cb(null, dir);
    },
    filename: (req, file, cb) => {
        cb(null, `analysis-${Date.now()}-${file.originalname}`);
    }
});
const upload = multer({ storage });

// @route   POST api/learner/analyze
// @desc    Upload video and get AI analysis
// @access  Public (or Protected)
router.post('/analyze', upload.single('video'), async (req, res) => {
    try {
        if (!req.file) {
            return res.status(400).json({ message: 'No video uploaded' });
        }

        const { skill_logic_id } = req.body;
        if (!skill_logic_id) {
            return res.status(400).json({ message: 'Skill Logic ID required' });
        }

        // Absolute path to the uploaded file
        const videoPath = path.resolve(req.file.path);

        // Call FastAPI Service
        // We send the file path so FastAPI can read it directly (assuming local dev / shared disk)

        // Option 1: Send File Path (Efficient for local)
        try {
            const response = await axios.post('http://localhost:8000/analyze/gameplay', null, {
                params: {
                    skill_logic_id: skill_logic_id,
                    file_path: videoPath
                }
            });

            // Delete file after analysis to save space? 
            // Maybe keep it for history. For now, we keep it.

            res.json(response.data);

        } catch (aiError) {
            console.error("AI Service Error:", aiError.message);
            if (aiError.response) {
                console.error("AI Response:", aiError.response.data);
                return res.status(502).json({ message: "AI Engine Error", details: aiError.response.data });
            }
            return res.status(503).json({ message: "AI Engine Unreachable" });
        }

    } catch (err) {
        console.error("Learner Analysis Error:", err);
        res.status(500).json({ message: err.message });
    }
});

module.exports = router;
