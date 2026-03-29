from pydantic import BaseModel
from typing import Optional

class Company(BaseModel):
    id: int
    name: str
    location: str