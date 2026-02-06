const mongoose = require('mongoose');
const Skill = require('../models/Skill');
require('dotenv').config();

// Standard Futsal Categories
const CAT_CONTROL = 'Ball Control';
const CAT_DRIBBLING = 'Dribbling';
const CAT_PASSING = 'Passing';
const CAT_DEFENDING = 'Defending';

const skills = [
  // Section 1: Ball Mastery & Control
  {
    skill_id: 'control_001',
    name: 'Sole Trap',
    category: CAT_CONTROL,
    difficulty: 'Beginner',
    description: 'Stop the ball dead using the sole of your foot.',
    steps: [
      { step_number: 1, description: 'Lift your foot slightly as the ball approaches.', image_url: 'placeholder_sole_1.jpg', key_landmark: 'ankle_height_lift' },
      { step_number: 2, description: 'Wedge the ball between sole and ground.', image_url: 'placeholder_sole_2.jpg', key_landmark: 'ankle_angle_20_deg' }
    ],
    reference_video_url: 'https://example.com/videos/sole_trap.mp4',
    thumbnail_url: 'https://example.com/thumbs/sole_trap.jpg',
    cv_tracking_logic: 'ankle_angle_check'
  },
  {
    skill_id: 'control_002',
    name: 'Sole Roll (Lateral)',
    category: CAT_CONTROL,
    difficulty: 'Intermediate',
    description: 'Roll the ball across your body using only the sole.',
    steps: [{ step_number: 1, description: 'Place sole on top of ball.', image_url: 'placeholder.jpg', key_landmark: 'foot_on_ball' }],
    reference_video_url: 'https://example.com/videos/sole_roll.mp4',
    thumbnail_url: 'https://example.com/thumbs/sole_roll.jpg',
    cv_tracking_logic: 'lateral_foot_movement'
  },
  {
    skill_id: 'control_003',
    name: 'Toe Taps',
    category: CAT_CONTROL,
    difficulty: 'Beginner',
    description: 'Lightly touch top of ball with alternating feet.',
    steps: [{ step_number: 1, description: 'Tap top of ball with right sole.', image_url: 'placeholder.jpg', key_landmark: 'touch_frequency' }],
    reference_video_url: 'https://example.com/videos/toe_taps.mp4',
    thumbnail_url: 'https://example.com/thumbs/toe_taps.jpg',
    cv_tracking_logic: 'touch_frequency_check'
  },
  {
    skill_id: 'control_004',
    name: 'The "L" Drag',
    category: CAT_CONTROL,
    difficulty: 'Intermediate',
    description: 'Pull ball back and push behind standing leg.',
    steps: [{ step_number: 1, description: 'Pull ball back.', image_url: 'placeholder.jpg', key_landmark: 'pull_back_motion' }],
    reference_video_url: 'https://example.com/videos/l_drag.mp4',
    thumbnail_url: 'https://example.com/thumbs/l_drag.jpg',
    cv_tracking_logic: 'l_shape_trajectory'
  },
  {
    skill_id: 'control_005',
    name: 'Sole Delay',
    category: CAT_CONTROL,
    difficulty: 'Advanced',
    description: 'Stop ball to bait defender, then explode.',
    steps: [{ step_number: 1, description: 'Freeze ball with sole.', image_url: 'placeholder.jpg', key_landmark: 'velocity_zero' }],
    reference_video_url: 'https://example.com/videos/sole_delay.mp4',
    thumbnail_url: 'https://example.com/thumbs/sole_delay.jpg',
    cv_tracking_logic: 'stop_start_velocity'
  },
  {
    skill_id: 'control_006',
    name: 'Inside-Outside (Flick)',
    category: CAT_CONTROL,
    difficulty: 'Advanced',
    description: 'Rapid touch inside then outside.',
    steps: [{ step_number: 1, description: 'Touch inside nicely.', image_url: 'placeholder.jpg', key_landmark: 'ankle_rotation' }],
    reference_video_url: 'https://example.com/videos/in_out.mp4',
    thumbnail_url: 'https://example.com/thumbs/in_out.jpg',
    cv_tracking_logic: 'ankle_rotation_speed'
  },

  // Section 2: Dribbling
  {
    skill_id: 'dribble_001',
    name: 'The Scissors',
    category: CAT_DRIBBLING,
    difficulty: 'Intermediate',
    description: 'Step over ball from inside to out.',
    steps: [{ step_number: 1, description: 'Circle foot around ball.', image_url: 'placeholder.jpg', key_landmark: 'foot_circle_motion' }],
    reference_video_url: 'https://example.com/videos/scissors.mp4',
    thumbnail_url: 'https://example.com/thumbs/scissors.jpg',
    cv_tracking_logic: 'foot_circle_landmark'
  },
  {
    skill_id: 'dribble_002',
    name: 'The Roll-Over',
    category: CAT_DRIBBLING,
    difficulty: 'Intermediate',
    description: 'Roll ball across body to beat defender.',
    steps: [{ step_number: 1, description: 'Roll ball fully across.', image_url: 'placeholder.jpg', key_landmark: 'ball_cross_body' }],
    reference_video_url: 'https://example.com/videos/rollover.mp4',
    thumbnail_url: 'https://example.com/thumbs/rollover.jpg',
    cv_tracking_logic: 'ball_crossing_midline'
  },
  {
    skill_id: 'dribble_003',
    name: 'Cruyff Turn',
    category: CAT_DRIBBLING,
    difficulty: 'Advanced',
    description: 'Fake pass, drag behind standing leg.',
    steps: [{ step_number: 1, description: 'Fake the shot.', image_url: 'placeholder.jpg', key_landmark: 'hip_rotation' }],
    reference_video_url: 'https://example.com/videos/cruyff.mp4',
    thumbnail_url: 'https://example.com/thumbs/cruyff.jpg',
    cv_tracking_logic: 'hip_rotation_180'
  },
  {
    skill_id: 'dribble_004',
    name: 'Body Feint',
    category: CAT_DRIBBLING,
    difficulty: 'Beginner',
    description: 'Drop shoulder one way, go other.',
    steps: [{ step_number: 1, description: 'Drop shoulder.', image_url: 'placeholder.jpg', key_landmark: 'shoulder_drop' }],
    reference_video_url: 'https://example.com/videos/body_feint.mp4',
    thumbnail_url: 'https://example.com/thumbs/body_feint.jpg',
    cv_tracking_logic: 'shoulder_vertical_displacement'
  },
  {
    skill_id: 'dribble_005',
    name: 'The "V" Pull',
    category: CAT_DRIBBLING,
    difficulty: 'Advanced',
    description: 'Pull back and push out in V shape.',
    steps: [{ step_number: 1, description: 'Pull back.', image_url: 'placeholder.jpg', key_landmark: 'v_shape_ball' }],
    reference_video_url: 'https://example.com/videos/v_pull.mp4',
    thumbnail_url: 'https://example.com/thumbs/v_pull.jpg',
    cv_tracking_logic: 'v_trajectory_tracking'
  },
  {
    skill_id: 'dribble_006',
    name: 'La Croqueta',
    category: CAT_DRIBBLING,
    difficulty: 'Intermediate',
    description: 'Shift ball inside to inside rapidly.',
    steps: [{ step_number: 1, description: 'Shift ball quickly.', image_url: 'placeholder.jpg', key_landmark: 'ball_shift_speed' }],
    reference_video_url: 'https://example.com/videos/croqueta.mp4',
    thumbnail_url: 'https://example.com/thumbs/croqueta.jpg',
    cv_tracking_logic: 'horizontal_ball_shift'
  },

  // Section 3: Passing
  {
    skill_id: 'pass_001',
    name: 'Toe Poke',
    category: CAT_PASSING,
    difficulty: 'Intermediate',
    description: 'Strike center of ball with toe.',
    steps: [{ step_number: 1, description: 'Poke with toe.', image_url: 'placeholder.jpg', key_landmark: 'minimal_backswing' }],
    reference_video_url: 'https://example.com/videos/toepoke.mp4',
    thumbnail_url: 'https://example.com/thumbs/toepoke.jpg',
    cv_tracking_logic: 'minimal_backswing_velocity'
  },
  {
    skill_id: 'pass_002',
    name: 'Inside Foot Pass',
    category: CAT_PASSING,
    difficulty: 'Beginner',
    description: 'Standard pass with inside of foot.',
    steps: [{ step_number: 1, description: 'Plant foot next to ball.', image_url: 'placeholder.jpg', key_landmark: 'plant_foot_dist' }],
    reference_video_url: 'https://example.com/videos/inside_pass.mp4',
    thumbnail_url: 'https://example.com/thumbs/inside_pass.jpg',
    cv_tracking_logic: 'plant_foot_distance'
  },
  {
    skill_id: 'pass_003',
    name: 'The Scoop Pass',
    category: CAT_PASSING,
    difficulty: 'Advanced',
    description: 'Lift ball over defender.',
    steps: [{ step_number: 1, description: 'Dig toe under ball.', image_url: 'placeholder.jpg', key_landmark: 'toe_dig' }],
    reference_video_url: 'https://example.com/videos/scoop.mp4',
    thumbnail_url: 'https://example.com/thumbs/scoop.jpg',
    cv_tracking_logic: 'vertical_ball_displacement'
  },
  {
    skill_id: 'pass_004',
    name: 'The Wall Pass',
    category: CAT_PASSING,
    difficulty: 'Intermediate',
    description: 'Pass and sprint.',
    steps: [{ step_number: 1, description: 'Pass.', image_url: 'placeholder.jpg', key_landmark: 'sprint_start' }],
    reference_video_url: 'https://example.com/videos/wall_pass.mp4',
    thumbnail_url: 'https://example.com/thumbs/wall_pass.jpg',
    cv_tracking_logic: 'sprint_after_pass'
  },

  // Section 4: Defending
  {
    skill_id: 'defend_001',
    name: 'Jockeying Stance',
    category: CAT_DEFENDING,
    difficulty: 'Beginner',
    description: 'Stay low, side on.',
    steps: [{ step_number: 1, description: 'Bend knees.', image_url: 'placeholder.jpg', key_landmark: 'knee_flexion_120' }],
    reference_video_url: 'https://example.com/videos/jockey.mp4',
    thumbnail_url: 'https://example.com/thumbs/jockey.jpg',
    cv_tracking_logic: 'stance_base_width'
  },
  {
    skill_id: 'defend_002',
    name: 'Block Tackle',
    category: CAT_DEFENDING,
    difficulty: 'Intermediate',
    description: 'Lead with inside of foot.',
    steps: [{ step_number: 1, description: 'Strong core.', image_url: 'placeholder.jpg', key_landmark: 'torso_angle' }],
    reference_video_url: 'https://example.com/videos/block.mp4',
    thumbnail_url: 'https://example.com/thumbs/block.jpg',
    cv_tracking_logic: 'torso_lean_angle'
  },
  {
    skill_id: 'defend_003',
    name: 'GK Split Save',
    category: CAT_DEFENDING,
    difficulty: 'Advanced',
    description: 'Drop to split save.',
    steps: [{ step_number: 1, description: 'Drop knee.', image_url: 'placeholder.jpg', key_landmark: 'knee_ground_dist' }],
    reference_video_url: 'https://example.com/videos/gk_split.mp4',
    thumbnail_url: 'https://example.com/thumbs/gk_split.jpg',
    cv_tracking_logic: 'gk_k_shape'
  },
  {
    skill_id: 'defend_004',
    name: 'GK Throw',
    category: CAT_DEFENDING,
    difficulty: 'Intermediate',
    description: 'Roll ball low and fast.',
    steps: [{ step_number: 1, description: 'Low release.', image_url: 'placeholder.jpg', key_landmark: 'release_height' }],
    reference_video_url: 'https://example.com/videos/gk_throw.mp4',
    thumbnail_url: 'https://example.com/thumbs/gk_throw.jpg',
    cv_tracking_logic: 'arm_arc_release'
  }
];

const seedDB = async () => {
  try {
    // Check if MONGODB_URI is defined
    if (!process.env.MONGODB_URI) {
      console.error("MONGODB_URI is not defined in .env file. Skipping DB connection.");
      return;
    }
    await mongoose.connect(process.env.MONGODB_URI, { useNewUrlParser: true, useUnifiedTopology: true });
    console.log('MongoDB Connected for Seeding');

    await Skill.deleteMany({});
    console.log('Cleared existing skills');

    await Skill.insertMany(skills);
    console.log('Seeded 20 Futsal Skills');

    mongoose.connection.close();
  } catch (err) {
    console.error(err);
  }
};

seedDB();
