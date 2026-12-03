# Week 6 – Docker Deep Dive

## Overview
This week focused on Docker containerization, image optimization, persistent storage, container networking, multi-container applications, troubleshooting, and image security.

## Learning Objectives
- Understand Docker images, containers, and Dockerfiles.
- Build optimized images using multi-stage builds.
- Manage persistent data using Docker volumes.
- Configure communication using Docker networks.
- Run multi-container applications using Docker Compose.
- Troubleshoot container startup issues.
- Apply basic Docker image security practices.

## Daily Progress

### Day 1 – Docker Images and Containers
- Learned the differences between Docker images and containers.
- Created a Dockerfile for a Python application.
- Built and ran a custom Docker image.

### Day 2 – Multi-Stage Builds
- Explored multi-stage Docker builds.
- Compared image sizes before and after optimization.
- Created a smaller production-ready Docker image.

### Day 3 – Docker Volumes and Networks
- Created Docker volumes for persistent data storage.
- Configured custom Docker networks.
- Tested container-to-container communication using container DNS.
- Verified HTTP connectivity between containers.

### Day 4 – Docker Compose
- Created a multi-container application using Docker Compose.
- Configured a Python application and PostgreSQL database.
- Used environment variables and `.env` files for configuration.
- Configured persistent PostgreSQL storage using Docker volumes.

### Day 5 – Break and Fix
- Introduced a deliberate application error.
- Investigated container logs to identify the issue.
- Fixed the application error and verified successful execution.

### Day 6 – Docker Image Security
- Explored Docker image security fundamentals.
- Used minimal base images and multi-stage builds.
- Configured `.dockerignore` to exclude unnecessary and sensitive files.
- Used Docker Scout to scan images for vulnerabilities.

### Day 7 – Review and Cleanup
- Finalized the Docker Compose application.
- Reviewed Dockerfiles, volumes, networks, and security configurations.
- Documented the learning outcomes and project structure.

## Tools & Technologies
- Docker
- Docker Desktop
- Docker Compose
- Python
- PostgreSQL
- Linux Containers
- Docker Scout
- Environment Variables
- `.dockerignore`

## Key Learnings
- Building and managing Docker images and containers.
- Optimizing images with multi-stage builds.
- Managing persistent storage and container networking.
- Orchestrating multi-container applications using Docker Compose.
- Debugging application failures through container logs.
- Applying basic container image security practices.

## Cleanup
Reviewed and cleaned up practice containers, images, networks, and other temporary resources where no longer needed.
