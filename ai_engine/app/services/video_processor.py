import cv2
import mediapipe as mp
import numpy as np

class VideoProcessor:
    def __init__(self):
        self.mp_pose = mp.solutions.pose
        self.pose = self.mp_pose.Pose(
            static_image_mode=False,
            model_complexity=1,
            smooth_landmarks=True,
            enable_segmentation=False,
            min_detection_confidence=0.5,
            min_tracking_confidence=0.5
        )

    def process_video(self, video_path):
        """
        Processes a video file to extract landmarks.
        For simplicity, this example extracts landmarks from the middle frame 
        or a representative frame, or aggregates them.
        
        For a real "Skill" analysis, we might need a time-series or specific keyframes.
        Here we will try to find a frame where the user is fully visible.
        """
        cap = cv2.VideoCapture(video_path)
        if not cap.isOpened():
            raise Exception(f"Could not open video: {video_path}")

        frames_data = []
        frame_count = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
        
        # Analyze every Nth frame to save time
        step = max(1, frame_count // 20) 

        current_frame = 0
        while cap.isOpened():
            success, image = cap.read()
            if not success:
                break

            if current_frame % step == 0:
                # Convert the BGR image to RGB.
                image.flags.writeable = False
                image = cv2.cvtColor(image, cv2.COLOR_BGR2RGB)
                results = self.pose.process(image)

                if results.pose_landmarks:
                    # Convert landmarks to a dictionary format expected by MistakeDetector
                    # Mediapipe gives 33 landmarks
                    frame_landmarks = {}
                    for idx, landmark in enumerate(results.pose_landmarks.landmark):
                        frame_landmarks[idx] = {
                            'x': landmark.x,
                            'y': landmark.y,
                            'z': landmark.z,
                            'visibility': landmark.visibility
                        }
                    frames_data.append(frame_landmarks)

            current_frame += 1

        cap.release()
        
        # Determine which frame to return. 
        # For now, return the one with best visibility or just the middle one.
        if frames_data:
            return frames_data[len(frames_data) // 2]
        
        return None
