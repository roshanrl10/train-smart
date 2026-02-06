const mongoose = require('mongoose');
const Skill = require('../models/Skill');
require('dotenv').config();

const skillsData = [
    // --- Level 1: Foundation (Biometrics) ---
    {
        skill_id: 'foundation_balance_001',
        name: 'Body Balance & Stance',
        category: 'Ball Control',
        difficulty: 'Beginner',
        level: 'Foundation',
        curriculum_step: 1,
        prerequisites: [],
        cv_benchmarks: {
            knee_angle_ideal: 160,
            max_hip_tilt: 10
        },
        description: 'Master the athletic stance. Feet shoulder-width apart, knees slightly bent, weight on toes.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', // Placeholder
        thumbnail_url: 'https://via.placeholder.com/300/0000FF/808080?text=Balance',
        steps: [
            { step_number: 1, description: 'Stand feet shoulder width apart', image_url: 'https://via.placeholder.com/150', key_landmark: 'feet_width > 30cm' },
            { step_number: 2, description: 'Bend knees slightly', image_url: 'https://via.placeholder.com/150', key_landmark: 'knee_angle < 170' }
        ],
        cv_tracking_logic: 'stance_logic',
    },

    // --- Level 2: Atomic Skills ---
    {
        skill_id: 'atomic_sole_trap_001',
        name: 'Sole Trap',
        category: 'Ball Control',
        difficulty: 'Beginner',
        level: 'Atomic',
        curriculum_step: 2,
        prerequisites: ['foundation_balance_001'],
        cv_benchmarks: {
            foot_arc_clearance: 5
        },
        description: 'Stop the ball dead using the sole of your foot.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
        thumbnail_url: 'https://via.placeholder.com/300/008000/FFFFFF?text=Sole+Trap',
        steps: [],
        cv_tracking_logic: 'sole_trap_logic',
    },
    {
        skill_id: 'atomic_toe_pokes_001',
        name: 'Toe Pokes',
        category: 'Passing',
        difficulty: 'Beginner',
        level: 'Atomic',
        curriculum_step: 2,
        prerequisites: ['foundation_balance_001'],
        cv_benchmarks: {},
        description: 'Quick short passes using the toe.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        thumbnail_url: 'https://via.placeholder.com/300/FFA500/000000?text=Toe+Pokes',
        steps: [],
        cv_tracking_logic: 'toe_poke_logic',
    },

    // --- Level 3: Compound Skills ---
    {
        skill_id: 'compound_step_over_001',
        name: 'The Step-over',
        category: 'Dribbling',
        difficulty: 'Intermediate',
        level: 'Compound',
        curriculum_step: 3,
        prerequisites: ['foundation_balance_001', 'atomic_sole_trap_001'],
        cv_benchmarks: {
            max_hip_tilt: 15,
            knee_angle_ideal: 145
        },
        description: 'Fake a move one way, go the other. Classic dribbling move.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
        thumbnail_url: 'https://via.placeholder.com/300/FF0000/FFFFFF?text=Step+Over',
        steps: [],
        cv_tracking_logic: 'step_over_logic',
    },
    {
        skill_id: 'compound_l_drag_001',
        name: 'L-Drag',
        category: 'Dribbling',
        difficulty: 'Intermediate',
        level: 'Compound',
        curriculum_step: 3,
        prerequisites: ['atomic_sole_trap_001'],
        cv_benchmarks: {},
        description: 'Drag the ball back and behind the standing leg.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        thumbnail_url: 'https://via.placeholder.com/300/800080/FFFFFF?text=L-Drag',
        steps: [],
        cv_tracking_logic: 'l_drag_logic',
    },

    // --- Level 4: Game Context ---
    {
        skill_id: 'game_shooting_pressure_001',
        name: 'Shooting Under Pressure',
        category: 'Finishing',
        difficulty: 'Advanced',
        level: 'Game Context',
        curriculum_step: 4,
        prerequisites: ['compound_step_over_001'],
        cv_benchmarks: {},
        description: 'Finish calmly while being closed down.',
        reference_video_url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
        thumbnail_url: 'https://via.placeholder.com/300/000000/FFFFFF?text=Shooting',
        steps: [],
        cv_tracking_logic: 'shooting_logic',
    }
];

const seedCurriculum = async () => {
    try {
        for (const skillData of skillsData) {
            // Check if exists
            const exists = await Skill.findOne({ skill_id: skillData.skill_id });
            if (!exists) {
                await Skill.create(skillData);
                console.log(`✅ Created Skill: ${skillData.name}`);
            } else {
                // Optional: Update fields if needed
                await Skill.updateOne({ skill_id: skillData.skill_id }, skillData);
                console.log(`🔄 Updated Skill: ${skillData.name}`);
            }
        }
        console.log('📚 Curriculum Seeded Successfully!');
    } catch (err) {
        console.error('❌ Error seeding curriculum:', err);
    }
};

module.exports = seedCurriculum;
