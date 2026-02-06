from fastapi import FastAPI, UploadFile, File
import uvicorn
from pydantic import BaseModel

app = FastAPI()

class AnalysisResult(BaseModel):
    mistake: str
    correction: str
    score: int

@app.get("/")
def read_root():
    return {"message": "Train Smart AI Engine Running"}

from app.logic.mistake_detector import SkillMistakeDetector

from app.services.video_processor import VideoProcessor

detector = SkillMistakeDetector()
video_processor = VideoProcessor()

@app.post("/analyze/gameplay")
async def analyze_gameplay(skill_logic_id: str, file_path: str = None, file: UploadFile = File(None)):
    """
    Analyzes gameplay video.
    Accepts either a local file_path (preferred for backend-backend comms) 
    or a raw file upload (for direct client uploads).
    """
    landmarks = None
    
    try:
        if file_path:
            # Analyze local file
            print(f"Processing local file: {file_path}")
            landmarks = video_processor.process_video(file_path)
        
        elif file:
            # Save uploaded file temporarily (not implemented fully for this snippet, focusing on path)
            # In real scenario, save 'file' to disk then process
            return {"error": "Direct file upload not fully implemented yet, use file_path"}
        
        else:
            return {"error": "No video provided"}

        if not landmarks:
             return {"mistake": "No person detected", "correction": "Ensure full body is visible", "score": 0}

        # Detect Mistakes
        result = detector.analyze(skill_logic_id, landmarks)
        return result

    except Exception as e:
        return {"error": str(e)}

@app.post("/validate/reel")
async def validate_reel(file: UploadFile = File(...)):
    # Placeholder for classification logic
    return {"is_football_related": True, "confidence": 0.95}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)
