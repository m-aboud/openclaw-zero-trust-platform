from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"

def test_secret_status_shape():
    response = client.get("/secret-status")
    assert response.status_code == 200
    body = response.json()
    assert "database_user_present" in body
    assert "database_password_present" in body
