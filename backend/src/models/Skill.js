const mongoose = require('mongoose');

const StepSchema = new mongoose.Schema({
  step_number: { type: Number, required: true },
  description: { type: String, required: true },
  image_url: { type: String, required: true },
  key_landmark: { type: String, required: true }, // e.g., "knee_angle < 160"
});

const SkillSchema = new mongoose.Schema({
  skill_id: { type: String, required: true, unique: true },
  name: { type: String, required: true },
  category: {
    type: String,
    enum: ['Ball Control', 'Dribbling', 'Passing', 'Finishing', 'Defending', 'Goalkeeping'],
    required: true
  },
  difficulty: {
    type: String,
    enum: ['Beginner', 'Intermediate', 'Advanced'],
    required: true
  },
  // Hierarchical Learning Fields
  level: {
    type: String,
    enum: ['Foundation', 'Atomic', 'Compound', 'Game Context'],
    required: true,
    default: 'Atomic'
  },
  curriculum_step: { type: Number, required: true, default: 1 },
  prerequisites: [{ type: String }], // List of skill_ids that must be completed first
  cv_benchmarks: {
    knee_angle_ideal: { type: Number },
    max_hip_tilt: { type: Number },
    foot_arc_clearance: { type: Number },
    success_threshold: { type: Number, default: 0.8 }, // e.g. 80% accuracy to pass
  },
  description: { type: String, required: true },
  steps: [StepSchema],
  reference_video_url: { type: String, required: true },
  thumbnail_url: { type: String, required: true },
  ideal_pose_data: { type: String }, // Path to JSON file with ideal pose data
  cv_tracking_logic: { type: String, required: true } // The specific logic ID for the AI engine
});

module.exports = mongoose.model('Skill', SkillSchema);
