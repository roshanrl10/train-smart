const express = require('express');
const router = express.Router();
const Reel = require('../models/Reel');
const multer = require('multer');

// Video Upload Storage Config
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, 'uploads/');
    },
    filename: (req, file, cb) => {
        cb(null, `${Date.now()}-${file.originalname}`);
    },
});
const upload = multer({ storage });

// @route   POST api/tutor/upload-reel
// @desc    Upload a reel
// @access  Tutor
router.post('/upload-reel', upload.single('file'), async (req, res) => {
    try {
        const { tutor_id, title, description } = req.body;

        if (!req.file) {
            return res.status(400).json({ message: 'No video file uploaded' });
        }

        const videoPath = `/uploads/${req.file.filename}`;

        const reel = new Reel({
            tutor_id, // In production, get this from req.user._id via auth middleware
            title,
            description,
            video_path: videoPath,
        });

        const createdReel = await reel.save();
        res.status(201).json(createdReel);

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   GET api/tutor/reels
// @desc    Get all reels
// @access  Public (or protected)
router.get('/reels', async (req, res) => {
    try {
        const reels = await Reel.find().populate('tutor_id', 'name email');
        res.json(reels);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

module.exports = router;
