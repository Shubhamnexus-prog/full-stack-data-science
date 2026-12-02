
from fastapi import FastAPI

app = FastAPI(
    title="Student Management API",
    description="Learn CRUD operations using FastAPI",
    version="1.0.0"
)

# Temporary database
students = [
    {"id": 1, "name": "Shubham", "age": 23, "course": "Data Science"},
    {"id": 2, "name": "Rahul", "age": 22, "course": "Python"}
]


# 1. GET - Welcome
@app.get("/")
def home():
    return {"message": "Welcome to Student API"}


# 2. GET - All students
@app.get("/students")
def get_students():
    return students


# 3. GET - Student by ID
@app.get("/students/{student_id}")
def get_student(student_id: int):
    for student in students:
        if student["id"] == student_id:
            return student

    return {"message": "Student not found"}


# 4. POST - Create student
@app.post("/students")
def create_student(student: dict):
    students.append(student)
    return {
        "message": "Student created successfully",
        "student": student
    }


# 5. PUT - Update student
@app.put("/students/{student_id}")
def update_student(student_id: int, updated_student: dict):
    for student in students:
        if student["id"] == student_id:
            student.update(updated_student)
            return {
                "message": "Student updated",
                "student": student
            }

    return {"message": "Student not found"}


# 6. DELETE - Delete student
@app.delete("/students/{student_id}")
def delete_student(student_id: int):
    for student in students:
        if student["id"] == student_id:
            students.remove(student)
            return {"message": "Student deleted successfully"}

    return {"message": "Student not found"}
