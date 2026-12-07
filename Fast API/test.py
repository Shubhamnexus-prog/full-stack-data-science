
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def home():
    return {"message": "FastAPI is running successfully!"}

@app.get("/about")
def about():
    return {"message": "Welcome to my FastAPI project"}

