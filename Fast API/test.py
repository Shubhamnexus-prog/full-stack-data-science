
from fastapi import FastAPI

app = FastAPI(
    title="My First FastAPI Project",
    description="Learning FastAPI with practical examples",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc"
)

@app.get("/")
def hello_world():
    return {"message": "Hello World"}
