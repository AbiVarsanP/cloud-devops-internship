# Week 5 – Git, GitHub & CI/CD Practice

## Project Overview

This project demonstrates the basics of Git, GitHub, Docker, and CI/CD using GitHub Actions.

The main goal is to automate Python testing and Docker image building whenever code is pushed to the GitHub repository.

## Technologies Used

- Git – Version control
- GitHub – Code hosting and collaboration
- GitHub Actions – CI/CD automation
- Python – Application and unit tests
- Docker – Containerization
- YAML – Workflow configuration

## Project Structure

```text
week5-git-practice/
│
├── .github/
│   └── workflows/
│       └── first-workflow.yml
│
├── app.py
├── test_app.py
├── Dockerfile
└── README.md
```

## Daily Learning Activities

### Day 1 – Git and GitHub Basics

- Created a GitHub repository.
- Practiced Git initialization, commits, and pushing changes.
- Created a feature branch.
- Created and merged a Pull Request into the main branch.

### Day 2 – GitHub Actions Basics

- Created a GitHub Actions workflow.
- Configured the workflow to trigger on every push.
- Learned about workflows, jobs, runners, and steps.

### Day 3 – Automated Testing

- Created a Python application (`app.py`).
- Created unit tests (`test_app.py`) using Python's unittest framework.
- Configured GitHub Actions to execute automated tests.
- Verified that tests passed in the pipeline.

### Day 4 – Docker Image Build

- Created a Dockerfile using `python:3.12-slim`.
- Configured a Docker build job in GitHub Actions.
- Used `needs: test` to make the Docker build wait for successful tests.
- Built the Docker image without pushing it to a registry.

### Day 5 – Break-and-Fix Pipeline

- Intentionally introduced a YAML syntax error.
- Pushed the broken workflow to GitHub.
- Read the GitHub Actions error logs.
- Identified and fixed the syntax error.
- Verified that the pipeline worked again.

### Day 6 – Secrets Management

- Created a dummy repository secret named `DEMO_API_KEY`.
- Accessed the secret using GitHub Actions.
- Passed it through an environment variable.
- Verified that the secret was available without printing its actual value.

### Day 7 – Review and Documentation

- Reviewed the complete Git and CI/CD workflow.
- Documented the project and pipeline in this README.

## CI/CD Pipeline

The GitHub Actions workflow is stored at:

`.github/workflows/first-workflow.yml`

The workflow triggers whenever code is pushed to the repository.

### Pipeline Flow

```text
Code Push to GitHub
        |
        v
GitHub Actions Trigger
        |
        v
   Test Job
        |
        v
Run Python Unit Tests
        |
        v
  Tests Passed?
        |
        v
  Docker Build Job
        |
        v
Build Docker Image
```

The Docker build job runs only after the test job succeeds.

### Workflow Jobs

**1. Test Job**

- Checks out the repository.
- Sets up Python.
- Runs `python -m unittest -v`.
- Accesses the GitHub repository secret securely.

**2. Docker Build Job**

- Checks out the repository.
- Builds the Docker image using the Dockerfile.
- Uses the image tag `week5-python-app:latest`.

Note: The Docker image is built in the GitHub Actions runner but is not pushed to Docker Hub or another container registry.

## Python Application

The project contains a simple addition function:

```python
def add_numbers(a, b):
    return a + b
```

Two unit tests verify the addition function and addition with zero.

Run tests locally:

```bash
python -m unittest -v
```

## Docker

Build the Docker image locally:

```bash
docker build -t week5-python-app:latest .
```

The Docker image runs the Python unit tests when started.

## GitHub Secrets

The workflow uses a repository secret:

- Secret name: `DEMO_API_KEY`
- Purpose: Practice secure credential access.
- Value: Dummy learning credential only.

The secret is accessed using:

```yaml
${{ secrets.DEMO_API_KEY }}
```

Sensitive values should never be hardcoded in source code or printed in workflow logs.

## Key Learnings

- Understanding Git version control and branching.
- Working with GitHub repositories and Pull Requests.
- Creating automated CI/CD workflows.
- Running Python unit tests automatically.
- Building Docker images through GitHub Actions.
- Troubleshooting failed pipelines using logs.
- Managing sensitive information using GitHub Secrets.

## Repository

GitHub: https://github.com/AbiVarsanP/week5-git-practice

---

**Week 5 completed: Git, GitHub, Docker and CI/CD fundamentals.**
