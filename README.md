# DEVOPS – Hotel Room Allocation CI/CD Project

A full-stack DevOps demonstration project: a Node.js Hotel Room Allocation System
with an automated CI/CD pipeline using Jenkins, Docker, Kubernetes, Prometheus, and Grafana.

---

## 📁 Project Structure

```
dEVOPS/
├── app.js                    # Node.js Express application
├── index.html                # Frontend UI
├── package.json              # NPM manifest
├── Dockerfile                # Docker image definition
├── .dockerignore
├── Jenkinsfile               # CI/CD pipeline (5 stages)
├── deploy.sh                 # Kubernetes deployment script
├── k8s/
│   ├── deployment.yaml       # App Deployment (2 replicas)
│   ├── service.yaml          # App NodePort Service (30001)
│   ├── prometheus-config.yaml# Prometheus ConfigMap
│   ├── prometheus-deploy.yaml# Prometheus Deployment
│   ├── prometheus-service.yaml # Prometheus NodePort (30090)
│   ├── grafana-deploy.yaml   # Grafana Deployment
│   └── grafana-service.yaml  # Grafana NodePort (30002)
└── monitoring/
    ├── docker-compose.yml    # Local monitoring stack
    └── prometheus.yml        # Local Prometheus config
```

---

## 🏗️ Architecture

```
GitHub → Jenkins → Docker Build → Docker Hub → Kubernetes Cluster
                                                    ↓
                                         Prometheus (scrapes /metrics)
                                                    ↓
                                              Grafana Dashboard
```

---

## 🚀 Quick Start

### 1. Run the App Locally
```bash
npm install
npm start
# Visit http://localhost:3000
```

### 2. Build & Run with Docker
```bash
docker build -t prajin06/devops-app .
docker run -d -p 3000:3000 --name devops-app prajin06/devops-app
```

### 3. Local Monitoring (Prometheus + Grafana)
```bash
cd monitoring
docker-compose up -d
# Prometheus → http://localhost:9090
# Grafana    → http://localhost:3001   (admin / admin123)
```

---

## ⚙️ Jenkins Pipeline Setup

1. Install Jenkins and these plugins:
   - **Git**, **Docker Pipeline**, **Credentials Binding**

2. Add Jenkins Credential:
   - **Kind**: Secret text
   - **ID**: `docker-token`
   - **Value**: Your Docker Hub access token

3. Create a new **Pipeline** job:
   - Source: Git → `https://github.com/prajin06/DEVOPS.git`
   - Script Path: `Jenkinsfile`

4. Run the pipeline → it will:
   - Checkout code
   - Build Docker image tagged `prajin06/devops-app:<BUILD_NUMBER>`
   - Push to Docker Hub
   - Deploy to Kubernetes

---

## ☸️ Kubernetes Deployment

### Prerequisites
- `kubectl` configured and pointing at your cluster
- Minikube / any K8s cluster

### Deploy All
```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get services
```

### Access Services (Minikube)
```bash
minikube service devops-service     # App    → port 30001
minikube service prometheus-service # Prometheus → 30090
minikube service grafana-service    # Grafana   → 30002
```

---

## 📊 Grafana Dashboard Setup

1. Open Grafana at `http://<node-ip>:30002`
2. Login: **admin / admin123**
3. Add Data Source → **Prometheus** → URL: `http://prometheus-service:9090`
4. Create Dashboard → Add panels:
   - **Total Rooms**: `total_rooms`
   - **Available Rooms**: `available_rooms`
   - **Occupied Rooms**: `occupied_rooms`
   - **Reserved Rooms**: `reserved_rooms`

---

## 📡 API Endpoints

| Method | Endpoint           | Description            |
|--------|--------------------|------------------------|
| GET    | `/api/rooms`       | List all rooms         |
| POST   | `/api/book/:id`    | Book a room            |
| POST   | `/api/release/:id` | Release a room         |
| GET    | `/metrics`         | Prometheus metrics     |

---

## 🔗 Links
- **Source Repo**: https://github.com/vishanthkannan/devops_project
- **Docker Hub**: https://hub.docker.com/r/prajin06/devops-app
- **CI/CD Repo**: https://github.com/prajin06/DEVOPS
