# Docker Deployment Guide

This guide shows you how to run the Inqira presentation using Docker and deploy it to various platforms.

## Quick Start with Docker

### Prerequisites
- [Docker](https://www.docker.com/get-started) installed on your machine
- [Docker Compose](https://docs.docker.com/compose/install/) (optional, but recommended)

### Option 1: Using Docker Compose (Easiest)

**Build and run:**
```bash
docker-compose up -d
```

**View the presentation:**
Open `http://localhost:8080` in your browser

**Stop the container:**
```bash
docker-compose down
```

### Option 2: Using Docker Commands

**Build the image:**
```bash
docker build -t inqira-presentation .
```

**Run the container:**
```bash
docker run -d -p 8080:8080 --name inqira-presentation inqira-presentation
```

**View the presentation:**
Open `http://localhost:8080` in your browser

**Stop and remove:**
```bash
docker stop inqira-presentation
docker rm inqira-presentation
```

### Option 3: Using npm Scripts

```bash
# Build the Docker image
npm run docker:build

# Run the container
npm run docker:run

# Or use docker-compose
npm run docker:up

# Stop docker-compose
npm run docker:down
```

## Deployment Options

### 1. Deploy to Fly.io (Recommended - Free Tier Available)

**Install Fly CLI:**
```bash
curl -L https://fly.io/install.sh | sh
```

**Create `fly.toml` in the presentation directory:**
```toml
app = "inqira-presentation"
primary_region = "sea"

[build]

[http_service]
  internal_port = 8080
  force_https = true
  auto_stop_machines = true
  auto_start_machines = true
  min_machines_running = 0

[[vm]]
  cpu_kind = "shared"
  cpus = 1
  memory_mb = 256
```

**Deploy:**
```bash
fly launch  # Follow the prompts
fly deploy  # Deploy the app
```

**Your presentation will be live at:** `https://inqira-presentation.fly.dev`

### 2. Deploy to Railway

**Install Railway CLI:**
```bash
npm i -g @railway/cli
```

**Deploy:**
```bash
railway login
railway init
railway up
```

**Get your URL:**
```bash
railway domain
```

### 3. Deploy to Render

1. Go to [render.com](https://render.com)
2. Click "New +" → "Web Service"
3. Connect your GitHub repository
4. Use these settings:
   - **Environment:** Docker
   - **Build Command:** (leave blank, Dockerfile will be used)
   - **Start Command:** (leave blank)
   - **Port:** 8080
5. Click "Create Web Service"

Your presentation will be live in a few minutes!

### 4. Deploy to Google Cloud Run

**Build and push to Google Container Registry:**
```bash
# Set your project ID
export PROJECT_ID=your-project-id

# Build and tag
docker build -t gcr.io/$PROJECT_ID/inqira-presentation .

# Push to GCR
docker push gcr.io/$PROJECT_ID/inqira-presentation

# Deploy to Cloud Run
gcloud run deploy inqira-presentation \
  --image gcr.io/$PROJECT_ID/inqira-presentation \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated \
  --port 8080
```

### 5. Deploy to AWS (ECS/Fargate)

**Push to Amazon ECR:**
```bash
# Authenticate Docker to ECR
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.us-east-1.amazonaws.com

# Create repository
aws ecr create-repository --repository-name inqira-presentation

# Build and tag
docker build -t inqira-presentation .
docker tag inqira-presentation:latest <account-id>.dkr.ecr.us-east-1.amazonaws.com/inqira-presentation:latest

# Push to ECR
docker push <account-id>.dkr.ecr.us-east-1.amazonaws.com/inqira-presentation:latest
```

Then deploy via ECS Console or use Fargate.

### 6. Deploy to DigitalOcean App Platform

1. Go to [DigitalOcean App Platform](https://cloud.digitalocean.com/apps)
2. Click "Create App"
3. Connect your GitHub repository
4. Select the `presentation` directory
5. DigitalOcean will auto-detect the Dockerfile
6. Click "Next" → "Launch App"

## Environment Variables

The presentation doesn't require any environment variables, but you can customize:

```bash
# In docker-compose.yml or Docker run command
environment:
  - NODE_ENV=production
  - PORT=8080  # Change port if needed
```

## Customization for Production

### Add a Custom Domain

Most platforms (Fly.io, Render, Railway) allow custom domains:

1. Go to your app settings
2. Add your custom domain (e.g., `presentation.inqira.com`)
3. Update your DNS with the provided CNAME/A records

### Enable HTTPS

All recommended platforms provide automatic HTTPS certificates via Let's Encrypt.

### Performance Optimization

The Docker image is already optimized:
- Uses Alpine Linux (small size)
- Only production dependencies installed
- Static file serving via http-server

**Image size:** ~50-60MB

## Troubleshooting

**Container won't start:**
```bash
# Check logs
docker logs inqira-presentation

# Or with docker-compose
docker-compose logs
```

**Port already in use:**
```bash
# Use a different port
docker run -d -p 8081:8080 inqira-presentation
```

**Image too large:**
The image should be ~50-60MB. If it's larger:
```bash
# Rebuild without cache
docker build --no-cache -t inqira-presentation .
```

## Clean Up

**Remove containers:**
```bash
docker-compose down
# Or
docker rm -f inqira-presentation
```

**Remove images:**
```bash
docker rmi inqira-presentation
```

**Remove all unused Docker resources:**
```bash
docker system prune -a
```

---

## Quick Reference

| Command | Description |
|---------|-------------|
| `docker-compose up -d` | Start in background |
| `docker-compose down` | Stop containers |
| `docker-compose logs -f` | View logs |
| `docker build -t inqira-presentation .` | Build image |
| `docker run -p 8080:8080 inqira-presentation` | Run container |
| `docker ps` | List running containers |
| `docker images` | List images |

---

**Need help?** Check the main [README.md](README.md) or open an issue.
