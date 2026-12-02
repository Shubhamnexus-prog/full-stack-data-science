
from fastapi import FastAPI
import json

app = FastAPI(
    title="Patient Management API",
    description="FastAPI application to manage patient records",
    version="1.0.0"
)

# Helper function to read patient records
def load_data():
    with open("patients.json", "r") as f:
        data = json.load(f)
    return data


@app.get("/")
def hello():
    return {"message": "Hello, World!"}


@app.get("/shubham-gupta")
def shubham_gupta():
    return {
        "message": "This is a FastAPI application created by Shubham Gupta."
    }


@app.get("/patient_record")
def patient_record():
    return {
        "message": "This is a FastAPI application to manage patient records."
    }


@app.get("/view")
def view():
    data = load_data()
    return data
