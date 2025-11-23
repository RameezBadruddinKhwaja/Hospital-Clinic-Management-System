"""
Hospital Management System - AI Microservice
FastAPI service for AI-powered features:
- Symptom triage
- Visit note summarization
- ICD code suggestion
"""

from fastapi import FastAPI, HTTPException, Depends, Header
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Optional
import os
from datetime import datetime

app = FastAPI(
    title="HMS AI Service",
    description="AI-powered features for Hospital Management System",
    version="1.0.0"
)

# CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # In production, specify your frontend domain
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# API Key Authentication
API_KEY = os.getenv("AI_API_KEY", "your-secret-api-key-change-in-production")

def verify_api_key(x_api_key: str = Header(...)):
    if x_api_key != API_KEY:
        raise HTTPException(status_code=403, detail="Invalid API Key")
    return x_api_key

# Pydantic Models
class TriageRequest(BaseModel):
    symptoms: List[str]
    patient_age: int
    gender: str
    existing_conditions: Optional[List[str]] = None

class TriageResponse(BaseModel):
    urgency_level: str  # "low", "medium", "high", "critical"
    recommended_action: str
    possible_conditions: List[str]
    questions_to_ask: List[str]

class SummarizeRequest(BaseModel):
    chief_complaint: str
    present_illness: Optional[str] = None
    examination_findings: Optional[str] = None
    diagnosis: Optional[str] = None
    treatment_plan: Optional[str] = None

class SummarizeResponse(BaseModel):
    soap_note: str
    summary: str

class ICDRequest(BaseModel):
    diagnosis: str
    symptoms: List[str]
    examination_findings: Optional[str] = None

class ICDResponse(BaseModel):
    suggested_codes: List[dict]  # [{"code": "J00", "description": "Acute nasopharyngitis"}]
    confidence: str

# Health check endpoint
@app.get("/")
def read_root():
    return {
        "service": "HMS AI Service",
        "status": "healthy",
        "timestamp": datetime.now().isoformat()
    }

@app.get("/health")
def health_check():
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat()
    }

# Triage endpoint
@app.post("/triage", response_model=TriageResponse)
async def triage_symptoms(
    request: TriageRequest,
    api_key: str = Depends(verify_api_key)
):
    """
    Analyze symptoms and provide triage recommendation.
    In production, this would use a trained ML model or call an LLM API.
    """

    # Simple rule-based triage (replace with ML model in production)
    critical_symptoms = ["chest pain", "difficulty breathing", "severe bleeding", "unconscious"]
    high_symptoms = ["high fever", "severe pain", "vomiting blood", "confusion"]

    symptoms_lower = [s.lower() for s in request.symptoms]

    # Determine urgency
    if any(symptom in " ".join(symptoms_lower) for symptom in critical_symptoms):
        urgency = "critical"
        action = "Immediate emergency care required. Call emergency services."
    elif any(symptom in " ".join(symptoms_lower) for symptom in high_symptoms):
        urgency = "high"
        action = "Urgent medical attention needed within 2-4 hours."
    elif len(request.symptoms) >= 3 or request.existing_conditions:
        urgency = "medium"
        action = "Schedule appointment within 24-48 hours."
    else:
        urgency = "low"
        action = "Can schedule routine appointment within 1 week."

    # Generate possible conditions (simplified)
    possible_conditions = []
    if "fever" in symptoms_lower:
        possible_conditions.extend(["Viral infection", "Bacterial infection"])
    if "cough" in symptoms_lower:
        possible_conditions.extend(["Upper respiratory infection", "Bronchitis"])
    if "headache" in symptoms_lower:
        possible_conditions.extend(["Tension headache", "Migraine"])

    # Questions to ask
    questions = [
        "How long have you been experiencing these symptoms?",
        "Have symptoms gotten worse or better over time?",
        "Are you currently taking any medications?",
        "Have you traveled recently?"
    ]

    return TriageResponse(
        urgency_level=urgency,
        recommended_action=action,
        possible_conditions=possible_conditions if possible_conditions else ["Further examination needed"],
        questions_to_ask=questions
    )

# Summarization endpoint
@app.post("/summarize-note", response_model=SummarizeResponse)
async def summarize_visit_note(
    request: SummarizeRequest,
    api_key: str = Depends(verify_api_key)
):
    """
    Generate SOAP note and summary from visit details.
    In production, this would use an LLM API like OpenAI or Anthropic.
    """

    # Generate SOAP note
    soap = f"""SOAP NOTE

S (Subjective):
Chief Complaint: {request.chief_complaint}
{f'History of Present Illness: {request.present_illness}' if request.present_illness else ''}

O (Objective):
{request.examination_findings if request.examination_findings else 'Examination findings to be documented'}

A (Assessment):
{request.diagnosis if request.diagnosis else 'Diagnosis pending further evaluation'}

P (Plan):
{request.treatment_plan if request.treatment_plan else 'Treatment plan to be determined'}
"""

    # Generate concise summary
    summary = f"Patient presented with {request.chief_complaint}. "
    if request.diagnosis:
        summary += f"Diagnosed with {request.diagnosis}. "
    if request.treatment_plan:
        summary += f"Treatment: {request.treatment_plan}"

    return SummarizeResponse(
        soap_note=soap.strip(),
        summary=summary.strip()
    )

# ICD code suggestion endpoint
@app.post("/suggest-icd", response_model=ICDResponse)
async def suggest_icd_codes(
    request: ICDRequest,
    api_key: str = Depends(verify_api_key)
):
    """
    Suggest ICD-10 codes based on diagnosis and symptoms.
    In production, this would use a comprehensive ICD-10 database and ML matching.
    """

    # Sample ICD-10 codes (in production, use a real database)
    icd_database = {
        "fever": [
            {"code": "R50.9", "description": "Fever, unspecified"},
        ],
        "cough": [
            {"code": "R05", "description": "Cough"},
        ],
        "headache": [
            {"code": "R51", "description": "Headache"},
        ],
        "hypertension": [
            {"code": "I10", "description": "Essential (primary) hypertension"},
        ],
        "diabetes": [
            {"code": "E11.9", "description": "Type 2 diabetes mellitus without complications"},
        ],
        "common cold": [
            {"code": "J00", "description": "Acute nasopharyngitis (common cold)"},
        ],
        "flu": [
            {"code": "J11.1", "description": "Influenza with other respiratory manifestations"},
        ],
    }

    # Find matching codes
    suggested_codes = []
    diagnosis_lower = request.diagnosis.lower()

    for condition, codes in icd_database.items():
        if condition in diagnosis_lower:
            suggested_codes.extend(codes)

    # Check symptoms too
    for symptom in request.symptoms:
        symptom_lower = symptom.lower()
        for condition, codes in icd_database.items():
            if condition in symptom_lower:
                suggested_codes.extend(codes)

    # Remove duplicates
    unique_codes = []
    seen = set()
    for code in suggested_codes:
        if code["code"] not in seen:
            unique_codes.append(code)
            seen.add(code["code"])

    confidence = "high" if len(unique_codes) > 0 else "low"

    if not unique_codes:
        unique_codes = [
            {"code": "R69", "description": "Illness, unspecified"}
        ]

    return ICDResponse(
        suggested_codes=unique_codes[:5],  # Return top 5
        confidence=confidence
    )

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
