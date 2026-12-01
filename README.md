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

### 1. Docker Deployment Verification
![Docker Deployment](screenshots/01-docker-deployment-verification.png)

### 2. Container Management
![Container Management](screenshots/02-docker-container-management.png)

### 3. Docker Images and Containers
![Docker Images](screenshots/03-docker-images-and-containers.png)

### 4. Nginx Website Deployment
![Nginx Website](screenshots/08-docker-nginx-website.png)

### 5. Dockerfile Configuration
![Dockerfile](screenshots/09-dockerfile-configuration.png)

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



---

# Project 9: Docker Hub Integration & CI/CD Automation

## Project Overview

This project extends the Docker containerization project by implementing an automated CI/CD pipeline using GitHub Actions and Docker Hub.

The pipeline automatically builds Docker images and publishes them to Docker Hub whenever code is pushed to the main branch.

## Technologies Used

- Docker
- Docker Hub
- GitHub Actions
- GitHub Secrets
- Docker Buildx
- Nginx
- Ubuntu Linux
- WSL2
- Git and GitHub

## Architecture

Developer → GitHub Repository → GitHub Actions → Docker Build → Docker Hub → Docker Container → Web Browser

## CI/CD Pipeline

The GitHub Actions workflow performs the following operations:

1. Checks out the GitHub repository.
2. Sets up Docker Buildx.
3. Authenticates with Docker Hub using GitHub repository secrets.
4. Builds the Docker image.
5. Publishes the image to Docker Hub.

Pull requests build the image without publishing it.

## GitHub Actions Workflow

Workflow file:

`.github/workflows/docker-build.yml`

The workflow uses:

- `actions/checkout@v5`
- `docker/setup-buildx-action@v3`
- `docker/login-action@v3`
- `docker/build-push-action@v6`

## Docker Hub Repository

**Image name:**

`jjerone123/my-web-project:latest`

**Docker Hub Repository:**

https://hub.docker.com/r/jjerone123/my-web-project

## GitHub Secrets and Authentication

Configured the following repository secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

These credentials allow GitHub Actions to authenticate securely with Docker Hub.

Sensitive credentials are stored as encrypted GitHub repository secrets rather than hardcoded into the workflow.

## Deployment and Verification

Pulled the published image:

```bash
docker pull jjerone123/my-web-project:latest
```

Verified the local image:

```bash
docker images
```

Launched a container using the Docker Hub image:

```bash
docker run -d --name dockerhub-test -p 8081:80 jjerone123/my-web-project:latest
```

Accessed the deployed website:

`http://localhost:8081`

Verified that the Nginx web application loaded successfully in the browser.

## Skills Demonstrated

- Docker image creation and management
- Container deployment
- Docker Hub image publishing
- GitHub Actions automation
- CI/CD pipeline configuration
- Secure credential management
- Docker Buildx
- Linux command-line operations
- Git version control
- Deployment verification

## Project Outcome

Successfully implemented an automated Docker image publishing pipeline using GitHub Actions and Docker Hub.

The project demonstrates the ability to build, publish, retrieve, and deploy container images through an automated workflow.

# Project 10: Kubernetes Deployment and Operations

## Project Overview

Deployed the Docker Hub web application to a Kubernetes cluster using Killercoda. Practiced managing application replicas, container health, resource allocation, networking, rolling updates, and rollbacks.

## Container Image

Docker Hub image:

`jjerone123/my-web-project:v2`

## Kubernetes Deployment

Created a Kubernetes Deployment named `my-web-project` and configured three replicas.

Practiced:
- Creating and managing Deployments
- Scaling from 3 to 5 replicas and back to 3
- Inspecting Pods and ReplicaSets
- Monitoring rollout status
- Using Kubernetes self-healing behavior

## Health Checks and Resource Management

Configured:

- Readiness probe using HTTP GET on port 80
- Liveness probe using HTTP GET on port 80
- CPU request: 50m
- CPU limit: 200m
- Memory request: 32Mi
- Memory limit: 64Mi

## Kubernetes Networking

Created a NodePort Service named `my-web-project`.

- Service type: NodePort
- Service port: 80
- Target port: 80
- Observed NodePort: 30416
- Verified three registered application endpoints

Tested application connectivity from inside the Kubernetes cluster using a temporary curl container.

The website returned the expected HTML, including:

`Version 2 - Kubernetes Deployment Successful`

## Rolling Updates and Rollbacks

Performed a rolling update from the Version 2 image to the `latest` image.

Successfully used:

`kubectl rollout undo deployment/my-web-project`

Verified that Kubernetes restored the Version 2 image and returned the deployment to three available replicas.

## Skills Demonstrated

- Kubernetes Deployments
- Pod and ReplicaSet management
- Horizontal replica scaling
- Readiness and liveness probes
- CPU and memory requests and limits
- Kubernetes Services and NodePort
- Service endpoints
- Application connectivity testing
- Rolling updates
- Deployment rollback
- Container image management
- Kubernetes troubleshooting

## Project Outcome

Successfully deployed and operated a containerized web application on Kubernetes.

Demonstrated application scaling, health monitoring, networking, resource management, rolling updates, and recovery through deployment rollback.
