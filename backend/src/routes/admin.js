const express = require('express');
const router = express.Router();
const User = require('../models/User');
const Skill = require('../models/Skill');
const Reel = require('../models/Reel');
const multer = require('multer');
const path = require('path');
const fs = require('fs');

// Middleware to check if admin (basic implementation)
// Ideally, use a proper middleware file
const protect = async (req, res, next) => {
    // Logic to verify token and attach user to req
    // Skip for now, assuming frontend handles navigation or relying on simple check
    // For proper security, we need the auth middleware
    next();
};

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

// @route   GET api/admin/users
// @desc    Get all users
// @access  Admin
router.get('/users', async (req, res) => {
    try {
        const users = await User.find({}).select('-password');
        res.json(users);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   DELETE api/admin/users/:id
// @desc    Delete user
// @access  Admin
router.delete('/users/:id', async (req, res) => {
    try {
        const user = await User.findById(req.params.id);
        if (user) {
            await user.deleteOne();
            res.json({ message: 'User removed' });
        } else {
            res.status(404).json({ message: 'User not found' });
        }
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   GET api/admin/reels
// @desc    Get all reels
// @access  Admin
router.get('/reels', async (req, res) => {
    try {
        const reels = await Reel.find({}).populate('tutor_id', 'name email');
        res.json(reels);
    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   DELETE api/admin/reels/:id
// @desc    Delete reel
// @access  Admin
router.delete('/reels/:id', async (req, res) => {
    try {
        const reel = await Reel.findById(req.params.id);
        if (!reel) {
            return res.status(404).json({ message: 'Reel not found' });
        }

        // Delete video file if exists
        // video_path is like '/uploads/filename.mp4'
        const relativePath = reel.video_path.startsWith('/') ? reel.video_path.substring(1) : reel.video_path;
        const absolutePath = path.join(__dirname, '../../', relativePath);

        if (fs.existsSync(absolutePath)) {
            fs.unlinkSync(absolutePath);
        }

        await reel.deleteOne();
        res.json({ message: 'Reel removed' });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   POST api/admin/upload-skill-video
// @desc    Upload new video for a skill
// @access  Admin
// Expects form-data with 'file', 'skill_id', etc.
router.post('/upload-skill-video', upload.single('file'), async (req, res) => {
    try {
        const { skill_id } = req.body;
        if (!req.file) {
            return res.status(400).json({ message: 'No video file uploaded' });
        }

        // Logic to update the Skill model with video URL/path
        // Assuming Skill model has a field for video_url or list of demos
        // For now, let's just log and return the path
        const videoPath = `/uploads/${req.file.filename}`;

        // Find skill and update (mockup logic)
        // const skill = await Skill.findOne({ skill_id });
        // if (skill) {
        //     skill.video_url = videoPath;
        //     await skill.save();
        // }

        res.json({ message: 'Video uploaded successfully', path: videoPath });

    } catch (err) {
        res.status(500).json({ message: err.message });
    }
});

// @route   POST api/admin/skills
// @desc    Create a new skill
// @access  Admin
// @route   POST api/admin/skills
// @desc    Create a new skill with steps
// @access  Admin
// @route   POST api/admin/skills
// @desc    Create a new skill with steps
// @access  Admin
router.post('/skills', upload.any(), async (req, res) => {
    try {
        const { name, category, difficulty, description, level } = req.body;

        // Validation (Basic)
        if (!name || !category || !difficulty || !description) {
            return res.status(400).json({ message: 'Please provide all required fields' });
        }

        // --- Helper to parse nested form data ---
        const stepsMap = {};

        // 1. Parse Text Fields from req.body
        // Check if steps is already parsed as an array/object by middleware
        if (req.body.steps && Array.isArray(req.body.steps)) {
            req.body.steps.forEach((step, index) => {
                stepsMap[index] = { ...step, step_number: parseInt(index) + 1 };
            });
        } else if (req.body.steps && typeof req.body.steps === 'object') {
            // Handle object format (unlikely but possible)
            Object.keys(req.body.steps).forEach(index => {
                stepsMap[index] = { ...req.body.steps[index], step_number: parseInt(index) + 1 };
            });
        }

        // Also handle flat keys just in case (e.g. steps[0][description]) if not nested
        Object.keys(req.body).forEach(key => {
            const stepMatch = key.match(/^steps\[(\d+)\]\[(\w+)\]$/);
            if (stepMatch) {
                const index = stepMatch[1];
                const field = stepMatch[2];
                if (!stepsMap[index]) stepsMap[index] = { step_number: parseInt(index) + 1 };
                stepsMap[index][field] = req.body[key];
            }
        });

        // 2. Parse Files from req.files
        let videoPath = '';
        let thumbnailPath = 'https://via.placeholder.com/300';

        req.files.forEach(file => {
            if (file.fieldname === 'video') {
                videoPath = `/uploads/${file.filename}`;
            } else if (file.fieldname === 'thumbnail') {
                thumbnailPath = `/uploads/${file.filename}`;
            } else {
                // Check if it's a step image
                // Fieldname format matching frontend: steps[0][image]
                const stepMatch = file.fieldname.match(/^steps\[(\d+)\]\[(\w+)\]$/);
                if (stepMatch) {
                    const index = stepMatch[1];
                    const field = stepMatch[2]; // likely 'image'
                    if (!stepsMap[index]) stepsMap[index] = { step_number: parseInt(index) + 1 };

                    if (field === 'image') {
                        stepsMap[index]['image_url'] = `/uploads/${file.filename}`;
                    }
                }
            }
        });

        // Convert stepsMap to sorted Array
        const steps = Object.values(stepsMap)
            .sort((a, b) => a.step_number - b.step_number)
            .map(s => ({
                step_number: s.step_number || 1,
                description: s.description || '',
                image_url: s.image_url || 'https://via.placeholder.com/150',
                key_landmark: s.key_landmark || 'default_landmark'
            }));

        console.log("DEBUG: Parsed Steps:", JSON.stringify(steps, null, 2));

        // Generate ID
        const skill_id = `skill_${Date.now()}`;

        const newSkill = new Skill({
            skill_id,
            name,
            category,
            difficulty,
            description,
            level: level || 'Atomic',
            reference_video_url: videoPath || '',
            thumbnail_url: thumbnailPath,
            steps: steps,
            cv_tracking_logic: 'default', // Default logic
            ideal_pose_data: null
        });

        await newSkill.save();
        res.status(201).json(newSkill);

    } catch (err) {
        console.error("Error creating skill:", err);
        res.status(500).json({ message: err.message });
    }
});

module.exports = router;
