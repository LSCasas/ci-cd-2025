# CI/CD 2025 – Spring Boot Project

A Java Spring Boot project showcasing a CI/CD pipeline with **Jenkins**, containerized with Docker. This repository includes a GitHub webhook to trigger builds and uses environment variables to manage secure configuration (no hard-coded secrets). This project is part of the **Curso: CI/CD con CircleCI y Jenkins** by EDteam and demonstrates best practices for building, testing, and deploying applications using modern DevOps tools.

---

## Table of Contents

- [Project Structure](#project-structure)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [CI/CD Pipeline](#cicd-pipeline)
- [Requirements](#requirements)
- [Learn More](#learn-more)

---

## Project Structure

```
ci-cd-2025/
├── src/
│   ├── main/
│   │   ├── java/com/jenkins_ci_cd/jenkins_ci_cd/Controller/
│   │   │   └── CourseController.java
│   │   ├── resources/
│   │   │   └── application.properties
│   └── test/
│       └── java/com/jenkins_ci_cd/jenkins_ci_cd/
├── target/
│   ├── classes/
│   └── test-classes/
├── Dockerfile
├── pom.xml
├── mvnw / mvnw.cmd
├── HELP.md
├── LICENSE
└── README.md
```

---

## Features

- REST API built with **Spring Boot**.
- Sample endpoint:
  - `GET /api/v1/nameCourse` → returns course name and status.
- **CI/CD integration with Jenkins**, triggered via a **GitHub webhook**.
- Uses **environment variables** to manage configuration and secrets (no hard-coded credentials).
- **Dockerfile** included for containerized builds.
- Example of DevOps practices: build automation, testing, and deployment.
- Optional Slack notifications for build status.

---

## Installation

1. Clone the repository:

```bash
git clone https://github.com/LSCasas/ci-cd-2025.git
cd ci-cd-2025
```

2. Build the project with Maven:

```bash
./mvnw clean package
```

3. Run the application:

```bash
java -jar target/*.jar
```

---

## Usage

### Running locally with Docker

```bash
docker build -t ci-cd-2025 .
docker run -p 8080:8080 ci-cd-2025
```

### API Example

```http
GET http://localhost:8080/api/v1/nameCourse
```

Response:

```json
{
  "course": "Curso: CI/CD con Jenkins y CircleCI",
  "status": "success"
}
```

---

## CI/CD Pipeline

- **GitHub webhook** triggers **Jenkins** on push or pull-request events.
- **Jenkins**: Builds the project, runs tests, and produces artifacts.
- Docker image is built and can be pushed to a registry.
- Deployment to target environment follows after successful build and tests.
- notifications to Slack configured in Jenkins.

Pipeline flow:

1. Commit pushed to GitHub.
2. GitHub webhook notifies Jenkins.
3. Jenkins builds the project and runs unit tests.
4. Docker image created and published.
5. Deployment to the target environment.

---

## Requirements

- Java 17+
- Maven 3+
- Docker installed
- Jenkins configured with access to the repository and webhook

---

## Learn More

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Jenkins Documentation](https://www.jenkins.io/doc/)
- [Docker Documentation](https://docs.docker.com/)

---
