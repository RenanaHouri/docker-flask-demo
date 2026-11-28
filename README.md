# docker-flask-demo

A small Flask REST API for QA students, packaged with Docker. It serves a read-only list of students from in-memory sample data, which makes it a simple target for practicing API testing and containerization.

## Tech stack

- Python 3.15
- Flask 3.1.2
- Docker

## API endpoints

| Method | Endpoint                 | Description                                   |
|--------|--------------------------|-----------------------------------------------|
| GET    | `/`                      | Welcome message and API version               |
| GET    | `/health`                | Health check, returns `{"status": "healthy"}` |
| GET    | `/students`              | List all students                             |
| GET    | `/students/<student_id>` | Get one student by ID (404 if not found)      |

Example response from `GET /students/1`:

```json
{"id": 1, "name": "Alice", "course": "QA Automation"}
```

## Running with Docker

```bash
docker build -t docker-flask-demo .
docker run -p 5000:5000 docker-flask-demo
```

The API is then available at http://localhost:5000.

## Running locally

```bash
python -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

## Project structure

```
.
├── app.py            # Flask application and routes
├── requirements.txt  # Python dependencies
├── Dockerfile        # Container image definition
└── .dockerignore     # Files excluded from the Docker build context
```
