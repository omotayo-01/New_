from pydantic import BaseModel

class Job(BaseModel):
    id: int
    title: str
    description: str
    location: str
    job_type: str
    company_id: int