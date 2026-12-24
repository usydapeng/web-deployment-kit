from typing import Literal

from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(title="Web Application API")


class Health(BaseModel):
    status: Literal["ok"]


@app.get("/api/health")
async def health() -> Health:
    return Health(status="ok")
