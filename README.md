# Project 7: Docker Containerization

## Project Overview

This project demonstrates how to containerize and deploy a static website using Docker and Nginx.

The application is packaged into a Docker image and deployed inside a container running on Ubuntu through WSL2.

## Technologies Used

- Docker
- Dockerfile
- Nginx (Alpine)
- Ubuntu Linux
- WSL2
- HTML
- Linux command line

## Architecture

Windows Host → Ubuntu (WSL2) → Docker Engine → Nginx Container → Web Application

## Dockerfile

```dockerfile
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

## Deployment Instructions

### 1. Build the Docker image

```bash
docker build -t my-web-project .
```

### 2. Run the container

```bash
docker run -d --name my-web-container -p 8080:80 my-web-project
```

### 3. Verify the container

```bash
docker ps
```

### 4. Access the website

Open:

http://localhost:8080

### 5. Test the HTTP response

```bash
curl -I http://localhost:8080
```

Expected result: HTTP 200 OK.

## Container Management

Stop the container:

```bash
docker stop my-web-container
```

Restart the container:

```bash
docker start my-web-container
```

View container logs:

```bash
docker logs my-web-container
```

Inspect container configuration:

```bash
docker inspect my-web-container
```

## Screenshots

Project evidence is available in the `screenshots/` directory.

- Docker deployment verification
- Container management
- Docker images and containers
- Nginx website deployment
- Dockerfile configuration

## Skills Demonstrated

- Docker image creation
- Container deployment
- Container lifecycle management
- Nginx web server configuration
- Port mapping
- HTTP troubleshooting
- Linux administration

## Project Outcome

Successfully built and deployed a containerized website using Docker and Nginx, verified container health, and confirmed successful HTTP communication with an HTTP 200 OK response.

This project demonstrates foundational containerization and DevOps skills relevant to cloud engineering.

