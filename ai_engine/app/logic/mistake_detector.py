import math

class SkillMistakeDetector:
    def __init__(self):
        self.logic_map = {
            'ankle_angle_check': self.check_sole_trap,
            'lateral_foot_movement': self.check_sole_roll,
            'touch_frequency_check': self.check_toe_taps,
            'l_shape_trajectory': self.check_l_drag,
            'stop_start_velocity': self.check_sole_delay,
            'ankle_rotation_speed': self.check_inside_outside,
            'foot_circle_landmark': self.check_scissors,
            'ball_crossing_midline': self.check_roll_over,
            'hip_rotation_180': self.check_cruyff_turn,
            'shoulder_vertical_displacement': self.check_body_feint,
            'v_trajectory_tracking': self.check_v_pull,
            'horizontal_ball_shift': self.check_la_croqueta,
            'minimal_backswing_velocity': self.check_toe_poke,
            'plant_foot_distance': self.check_inside_pass,
            'vertical_ball_displacement': self.check_scoop_pass,
            'sprint_after_pass': self.check_wall_pass,
            'stance_base_width': self.check_jockeying,
            'torso_lean_angle': self.check_block_tackle,
            'gk_k_shape': self.check_gk_split_save,
            'arm_arc_release': self.check_gk_throw,
            'default': self.default_check
        }

    def analyze(self, tracking_logic_id, landmarks):
        handler = self.logic_map.get(tracking_logic_id, self.logic_map['default'])
        return handler(landmarks)

    def calculate_angle(self, a, b, c):
        # Simplified 2D angle
        if not a or not b or not c: return 0
        ang = math.degrees(math.atan2(c['y']-b['y'], c['x']-b['x']) - math.atan2(a['y']-b['y'], a['x']-b['x']))
        return ang + 360 if ang < 0 else ang

    # --- Section 1: Control ---
    def check_sole_trap(self, landmarks):
        # Logic: Ankle angled up (~20 deg). 
        # Mock: Random pass for now
        return {"mistake": None, "score": 9, "note": "Great sole control."}

    def check_sole_roll(self, landmarks):
        return {"mistake": "Foot lost contact", "correction": "Keep sole glued to ball.", "score": 7}

    def check_toe_taps(self, landmarks):
        return {"mistake": None, "score": 10, "note": "Excellent rhythm."}

    def check_l_drag(self, landmarks):
        return {"mistake": "Ball not behind leg", "correction": "Pull it cleanly behind standing leg.", "score": 6}

    def check_sole_delay(self, landmarks):
        return {"mistake": None, "score": 8}

    def check_inside_outside(self, landmarks):
        return {"mistake": "Too slow", "correction": "Flick the ankle faster.", "score": 5}

    # --- Section 2: Dribbling ---
    def check_scissors(self, landmarks):
        return {"mistake": None, "score": 9, "note": "Good circle motion."}

    def check_roll_over(self, landmarks):
        return {"mistake": "Didn't cross body", "correction": "Roll ball fully to other side.", "score": 6}

    def check_cruyff_turn(self, landmarks):
        return {"mistake": None, "score": 10}

    def check_body_feint(self, landmarks):
        return {"mistake": "Shoulders too stiff", "correction": "Drop your shoulder to sell the fake.", "score": 5}

    def check_v_pull(self, landmarks):
        return {"mistake": None, "score": 8}

    def check_la_croqueta(self, landmarks):
        return {"mistake": "Too wide", "correction": "Keep feet closer for rapid shift.", "score": 7}

    # --- Section 3: Passing ---
    def check_toe_poke(self, landmarks):
        return {"mistake": "Backswing detected", "correction": "No backswing! Snap with toe.", "score": 4}

    def check_inside_pass(self, landmarks):
        return {"mistake": None, "score": 9}

    def check_scoop_pass(self, landmarks):
        return {"mistake": "Not enough lift", "correction": "Dig toe deeper under ball.", "score": 6}

    def check_wall_pass(self, landmarks):
        return {"mistake": "Standing still", "correction": "Sprint immediately after passing.", "score": 5}

    # --- Section 4: Defending ---
    def check_jockeying(self, landmarks):
        # Example Real Check: Knee Flexion
        # Hip(23), Knee(25), Ankle(27)
        if 23 in landmarks and 25 in landmarks and 27 in landmarks:
             angle = self.calculate_angle(landmarks[23], landmarks[25], landmarks[27])
             if angle > 150:
                 return {"mistake": "Standing straight", "correction": "Bend knees!", "score": 4}
        return {"mistake": None, "score": 9}

    def check_block_tackle(self, landmarks):
        return {"mistake": "Leaning back", "correction": "Lean forward into the tackle.", "score": 5}

    def check_gk_split_save(self, landmarks):
        return {"mistake": None, "score": 10, "note": "Perfect K-shape."}

    def check_gk_throw(self, landmarks):
        return {"mistake": "Release too high", "correction": "Release ball closer to ground.", "score": 6}

    def default_check(self, landmarks):
        return {"mistake": "General Form Error", "correction": "Watch tutorial again.", "score": 5}
