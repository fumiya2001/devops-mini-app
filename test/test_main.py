from dotenv import load_dotenv
from fastapi.testclient import TestClient

load_dotenv("compose/test/.env", override=True)

from app.main import app

client = TestClient(app)

def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    #assert response.json() == {"status": "ok"}

def test_not_found():
    response = client.get("/not-found")
    assert response.status_code == 404
    assert response.json() == {"detail": "Not Found"}

def test_db():
    response = client.get("/db")
    assert response.status_code == 200
    assert response.json() == {"database": "Database connection successful"}

def test_get_persons():
    response = client.get("/persons")
    assert response.status_code == 200
    data = response.json()
    assert "person" in data
    assert isinstance(data["person"], list)