import 'package:injectable/injectable.dart';
import '../../domain/entities/skill.dart';
import '../../domain/repositories/skill_repository.dart';

class MockSkillRepository implements SkillRepository {
  final List<Skill> _dummySkills = [
    // --- Section 1: Ball Mastery & Control ---
    const Skill(
      id: 'control_001',
      title: 'Sole Trap',
      category: 'Ball Control',
      description: 'Keep your heel down, toe up. Do not stamp on the ball.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Angle ankle ~20° upward.', 
          imageUrl: 'https://placeholder.com/sole_trap_1.jpg', 
          keyLandmark: 'ankle_height_lift'
        ),
        SkillStep(
          stepNumber: 2, 
          description: 'Stop ball under sole.', 
          imageUrl: 'https://placeholder.com/sole_trap_2.jpg', 
          keyLandmark: 'ball_stop_under_foot'
        ),
      ],
      difficulty: 'Beginner',
      cvTrackingLogic: 'ankle_angle_check',
    ),
    const Skill(
      id: 'control_002',
      title: 'Sole Roll (Lateral)',
      category: 'Ball Control',
      description: 'Roll the ball across your body using only the sole.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Lateral movement of foot while ball attached.', 
          imageUrl: 'https://placeholder.com/sole_roll.jpg', 
          keyLandmark: 'lateral_foot_movement'
        ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'lateral_foot_movement',
    ),
    const Skill(
      id: 'control_003',
      title: 'Toe Taps',
      category: 'Ball Control',
      description: 'Lightly touch the top of the ball with alternating feet. Keep head/chest upright.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Consistent foot-to-ball contact.', 
          imageUrl: 'https://placeholder.com/toe_taps.jpg', 
          keyLandmark: 'touch_frequency'
        ),
      ],
      difficulty: 'Beginner',
      cvTrackingLogic: 'touch_frequency_check',
    ),
    const Skill(
      id: 'control_004',
      title: 'The "L" Drag',
      category: 'Ball Control',
      description: 'Pull the ball back with the sole and push it behind your standing leg.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Pull back and push behind.', 
          imageUrl: 'https://placeholder.com/l_drag.jpg', 
          keyLandmark: 'pull_back_motion'
        ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'l_shape_trajectory',
    ),
    const Skill(
      id: 'control_005',
      title: 'Sole Delay',
      category: 'Ball Control',
      description: 'Stop the ball with your sole to bait a defender, then explode.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Zero velocity ... then explode!', 
          imageUrl: 'https://placeholder.com/sole_delay.jpg', 
          keyLandmark: 'velocity_zero'
        ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'stop_start_velocity',
    ),
    const Skill(
      id: 'control_006',
      title: 'Inside-Outside (Flick)',
      category: 'Ball Control',
      description: 'Rapid touch with inside then outside of the same foot.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
        SkillStep(
          stepNumber: 1, 
          description: 'Fast ankle rotation inside-out.', 
          imageUrl: 'https://placeholder.com/inside_outside.jpg', 
          keyLandmark: 'ankle_rotation'
        ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'ankle_rotation_speed',
    ),

    // --- Section 2: Dribbling & Feints ---
    const Skill(
      id: 'dribble_001',
      title: 'The Scissors',
      category: 'Dribbling',
      description: 'Step over the ball from inside to out without touching it. Keep knees bent.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Circle foot around ball.', 
           imageUrl: 'https://placeholder.com/scissors.jpg', 
           keyLandmark: 'foot_circle_motion'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'foot_circle_landmark',
    ),
    const Skill(
      id: 'dribble_002',
      title: 'The Roll-Over',
      category: 'Dribbling',
      description: 'Roll the ball across your body to beat a defender.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Ball crosses center-line of body.', 
           imageUrl: 'https://placeholder.com/rollover.jpg', 
           keyLandmark: 'ball_cross_body'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'ball_crossing_midline',
    ),
    const Skill(
      id: 'dribble_003',
      title: 'Cruyff Turn',
      category: 'Dribbling',
      description: 'Fake a pass, drag the ball behind your standing leg.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: '180° hip rotation.', 
           imageUrl: 'https://placeholder.com/cruyff.jpg', 
           keyLandmark: 'hip_rotation'
         ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'hip_rotation_180',
    ),
    const Skill(
      id: 'dribble_004',
      title: 'Body Feint',
      category: 'Dribbling',
      description: 'Drop your shoulder one way, take the ball the other.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Drop shoulder (center of mass).', 
           imageUrl: 'https://placeholder.com/body_feint.jpg', 
           keyLandmark: 'shoulder_drop'
         ),
      ],
      difficulty: 'Beginner',
      cvTrackingLogic: 'shoulder_vertical_displacement',
    ),
    const Skill(
      id: 'dribble_005',
      title: 'The "V" Pull',
      category: 'Dribbling',
      description: 'Pull ball back at an angle and push it out the other side.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'V-shaped trajectory.', 
           imageUrl: 'https://placeholder.com/v_pull.jpg', 
           keyLandmark: 'v_shape_ball'
         ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'v_trajectory_tracking',
    ),
    const Skill(
      id: 'dribble_006',
      title: 'La Croqueta',
      category: 'Dribbling',
      description: 'Rapidly shift the ball from the inside of one foot to the other.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1250.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Horizontal shift between feet.', 
           imageUrl: 'https://placeholder.com/croqueta.jpg', 
           keyLandmark: 'ball_shift_speed'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'horizontal_ball_shift',
    ),

    // --- Section 3: Passing & Shooting ---
    const Skill(
      id: 'pass_001',
      title: 'Toe Poke (The Punt)',
      category: 'Passing',
      description: 'Strike the center of the ball with your toe. No backswing.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Minimal hip extension (No backswing).', 
           imageUrl: 'https://placeholder.com/toe_poke.jpg', 
           keyLandmark: 'minimal_backswing'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'minimal_backswing_velocity',
    ),
    const Skill(
      id: 'pass_002',
      title: 'Inside Foot Pass',
      category: 'Passing',
      description: 'Ankle locked, toes out. Follow through toward the target.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Plant foot < 15cm from ball.', 
           imageUrl: 'https://placeholder.com/inside_pass.jpg', 
           keyLandmark: 'plant_foot_dist'
         ),
      ],
      difficulty: 'Beginner',
      cvTrackingLogic: 'plant_foot_distance',
    ),
    const Skill(
      id: 'pass_003',
      title: 'The Scoop Pass',
      category: 'Passing',
      description: 'Get your toe under the ball and lift it over a defender.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Digging motion under ball.', 
           imageUrl: 'https://placeholder.com/scoop.jpg', 
           keyLandmark: 'toe_dig'
         ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'vertical_ball_displacement',
    ),
    const Skill(
      id: 'pass_004',
      title: 'The Wall Pass',
      category: 'Passing',
      description: 'Pass and immediately sprint into the space.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Sprint immediately after pass.', 
           imageUrl: 'https://placeholder.com/wall_pass.jpg', 
           keyLandmark: 'sprint_start'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'sprint_after_pass',
    ),

    // --- Section 4: Defending & Goalkeeping ---
    const Skill(
      id: 'defend_001',
      title: 'Jockeying Stance',
      category: 'Defending',
      description: 'Stay low, side-on, weight on the balls of your feet.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Knee flexion 120°-140°. Wide base.', 
           imageUrl: 'https://placeholder.com/jockey.jpg', 
           keyLandmark: 'knee_flexion_120'
         ),
      ],
      difficulty: 'Beginner',
      cvTrackingLogic: 'stance_base_width',
    ),
    const Skill(
      id: 'defend_002',
      title: 'Block Tackle',
      category: 'Defending',
      description: 'Lead with the inside of the foot, keep your body behind it.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Lean forward (Torso angle).', 
           imageUrl: 'https://placeholder.com/block_tackle.jpg', 
           keyLandmark: 'torso_angle'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'torso_lean_angle',
    ),
    const Skill(
      id: 'defend_003',
      title: 'GK Split Save',
      category: 'Defending',
      description: 'Drop into a "K" shape or split to block a low shot.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Drop knee (K-shape detection).', 
           imageUrl: 'https://placeholder.com/gk_split.jpg', 
           keyLandmark: 'knee_ground_dist'
         ),
      ],
      difficulty: 'Advanced',
      cvTrackingLogic: 'gk_k_shape',
    ),
    const Skill(
      id: 'defend_004',
      title: 'GK Throw (Release)',
      category: 'Defending',
      description: 'Roll the ball out low and fast for a quick counter-attack.',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbnailUrl: 'https://img.freepik.com/free-photo/soccer-players-action-professional-stadium_654080-1751.jpg',
      steps: [
         SkillStep(
           stepNumber: 1, 
           description: 'Low release near ground.', 
           imageUrl: 'https://placeholder.com/gk_throw.jpg', 
           keyLandmark: 'release_height'
         ),
      ],
      difficulty: 'Intermediate',
      cvTrackingLogic: 'arm_arc_release',
    ),
  ];

  @override
  Future<List<Skill>> getSkills() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _dummySkills;
  }

  @override
  Future<Skill> getSkillById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _dummySkills.firstWhere((skill) => skill.id == id);
  }
}
