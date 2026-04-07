# Enterprise Monitoring & Logging Stack Dockerfile
# Package: ghcr.io/Im044/enterprise-monitoring-logging
# Built via GitHub Actions

FROM alpine:3.19

LABEL maintainer="MOHD MUFFASIL <Im044>"
LABEL description="Enterprise Monitoring & Logging Stack with ELK, Prometheus, Grafana, and Loki"
LABEL org.opencontainers.image.source="https://github.com/Im044/enterprise-monitoring-logging"
LABEL org.opencontainers.image.description="Real-time log aggregation, metrics visualization, alerting, and performance monitoring"

# Install Docker Compose for orchestration
RUN apk add --no-cache docker-compose docker-cli

# Copy the docker-compose configuration
COPY docker-compose.yml /app/docker-compose.yml
COPY SETUP.md /app/SETUP.md
COPY KUBERNETES-GUIDE.md /app/KUBERNETES-GUIDE.md
COPY README.md /app/README.md

WORKDIR /app
# Version: 1.0.0

# Default command - show usage
CMD ["/bin/sh", "-c", "echo 'Enterprise Monitoring & Logging Stack' && echo 'Use docker-compose up -d to start the stack' && cat SETUP.md"]
