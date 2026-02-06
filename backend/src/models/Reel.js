const mongoose = require('mongoose');

const reelSchema = new mongoose.Schema({
    tutor_id: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User',
        required: true,
    },
    title: {
        type: String,
        required: true,
    },
    description: {
        type: String,
    },
    video_path: {
        type: String,
        required: true,
    },
    thumbnail_path: {
        type: String,
    },
}, { timestamps: true });

module.exports = mongoose.model('Reel', reelSchema);
