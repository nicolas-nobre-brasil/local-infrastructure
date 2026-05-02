# 🧱 Local Infrastructure Stack

![Linux](https://img.shields.io/badge/OS-Ubuntu%2026.04-E95420?logo=ubuntu\&logoColor=white)
![Docker](https://img.shields.io/badge/Container-Docker-2496ED?logo=docker\&logoColor=white)
![Make](https://img.shields.io/badge/Automation-Make-064F8C?logo=gnu\&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1?logo=postgresql\&logoColor=white)
![MongoDB](https://img.shields.io/badge/Database-MongoDB-47A248?logo=mongodb\&logoColor=white)
![Redis](https://img.shields.io/badge/Cache-Redis-DC382D?logo=redis\&logoColor=white)
![RabbitMQ](https://img.shields.io/badge/Queue-RabbitMQ-FF6600?logo=rabbitmq\&logoColor=white)
![MinIO](https://img.shields.io/badge/Storage-MinIO-C72E49?logo=minio\&logoColor=white)

---

## 📚 Table of Contents

* [About Me](#about-me)
* [Purpose of This Repository](#purpose-of-this-repository)
* [Environment](#environment)
* [Project Structure](#project-structure)
* [Prerequisites](#prerequisites)
* [Step-by-Step Setup](#step-by-step-setup)
* [Common Issues](#common-issues)
* [Running the Infrastructure](#running-the-infrastructure)
* [Available Services](#available-services)
* [Design Philosophy](#design-philosophy)
* [License](#license)

---

## 👨‍💻 About Me

I’m a backend developer with experience in **Generative AI**, cloud architectures, and scalable systems.

I enjoy building and deploying applications in the cloud. However, since keeping cloud resources running continuously can be costly, I created this repository as a **local development infrastructure**.

This setup allows me to:

* Simulate real-world cloud services locally
* Build and test applications without external costs
* Design systems using **Clean Architecture** and **Ports and Adapters (Hexagonal Architecture)**
* Seamlessly migrate solutions to cloud environments later

---

## 🚀 Purpose of This Repository

This project provides a **production-like local environment** using containerized services such as:

* PostgreSQL
* MongoDB
* MinIO
* Redis
* RabbitMQ

The goal is to replicate a cloud-like environment locally for development and experimentation.

---

## 🐧 Environment

This setup was built and tested on:

* **Operating System:** Ubuntu 26.04
* **Container Runtime:** Docker (official installation)
* **Orchestration:** Docker Compose
* **Automation:** Makefile

---

## 📁 Project Structure

```bash
local-infrastructure/
├── Docker/
│   └── docker-compose.yml
├── Makefile

local-infrastructure-mounts/
├── postgres/
├── mongo/
└── minio/
```

> The `local-infrastructure-mounts` directory is intentionally outside the project folder to persist data independently from the codebase.

---

## ⚙️ Prerequisites

Before running this infrastructure, make sure your system has:

* Linux (Ubuntu recommended)
* Docker (official version)
* Make

---

## 🛠️ Step-by-Step Setup

### 1. Update your system

```bash
sudo apt update
sudo apt upgrade -y
```

---

### 2. Install required tools

```bash
sudo apt install make -y
```

Optional:

```bash
sudo apt install build-essential -y
```

---

### 3. Install Docker (Official Method)

```bash
sudo apt remove docker docker-engine docker.io containerd runc
```

```bash
sudo apt install -y ca-certificates curl gnupg
```

```bash
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
```

```bash
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo $VERSION_CODENAME) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

```bash
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

---

### 4. Post-install configuration

```bash
sudo usermod -aG docker $USER
```

Then:

* Restart your system
  or
* Log out and log back in

---

### 5. Verify installation

```bash
docker ps
```

---

## ⚠️ Common Issues

### Missing commands

```bash
Command 'make' not found
```

Fix:

```bash
sudo apt install make
```

---

### Docker command not found

Avoid installing:

```bash
sudo apt install docker.io
```

Use the official Docker installation instead.

---

## 🚀 Running the Infrastructure

To simplify usage, a **Makefile** is provided.

Start everything:

```bash
make up
```

To explore all available commands:

```bash
make help
```

---
