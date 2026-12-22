import os
from typing import Literal

import psycopg2
from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

DB_HOST = os.getenv("DB_HOST")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_PORT = os.getenv("DB_PORT")


@app.get("/")
def root():
    return {"message": "DevOps mini app is running"}


@app.get("/health")
def health():
    return {"status": "chaging the statement to check if new veerion of docker image is pushed to ECR"}


@app.get("/db")
def check_db():
    conn = psycopg2.connect(
        host=DB_HOST,
        dbname=DB_NAME,
        user=DB_USER,
        port=DB_PORT,
        password=DB_PASSWORD,
    )
    cur = conn.cursor()
    cur.execute("SELECT 'Database connection successful'")
    result = cur.fetchone()[0]
    cur.close()
    conn.close()

    return {"database": result}

@app.get("/persons")
def get_persons():
    conn = psycopg2.connect(
        host=DB_HOST,
        dbname=DB_NAME,
        user=DB_USER,
        port=DB_PORT,
        password=DB_PASSWORD,
    )
    cur = conn.cursor()
    cur.execute("SELECT * FROM person")
    result = cur.fetchall()
    cur.close()
    conn.close()

    return {"person": result}

class Person(BaseModel):
    person_id: int
    name: str
    sex: Literal["M", "F"]
    age: int

@app.post("/persons")
def add_person(person: Person):
    conn = psycopg2.connect(
        host=DB_HOST,
        dbname=DB_NAME,
        user=DB_USER,
        port=DB_PORT,
        password=DB_PASSWORD,
    )
    cur = conn.cursor()
    cur.execute(
        "INSERT INTO person (person_id, name, sex, age) VALUES (%s, %s, %s, %s)",
        (person.person_id, person.name, person.sex, person.age),
    )
    conn.commit()
    cur.close()
    conn.close()

    return {"message": "Person added successfully"}