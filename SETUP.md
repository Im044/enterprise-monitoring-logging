# 📊 Enterprise Monitoring & Logging Stack - Setup Guide

## Overview
This guide provides step-by-step instructions to deploy and configure the complete monitoring and logging stack consisting of ELK (Elasticsearch, Logstash, Kibana), Prometheus, Grafana, and Loki.

## ✅ Prerequisites
- Docker 20.10+
- Docker Compose 2.0+
- 8GB RAM minimum (16GB recommended)
- 30GB disk space
- Linux, macOS, or Windows with WSL2

## 🚀 Quick Start

### Step 1: Clone or Download Repository
```bash
git clone https://github.com/Im044/enterprise-monitoring-logging.git
cd enterprise-monitoring-logging
```

### Step 2: Start All Services
```bash
docker-compose up -d
```

### Step 3: Verify Services are Running
```bash
docker-compose ps
```

All services should show "Up" status.

## 📍 Service Access URLs

| Service | URL | Default Credentials |
|---------|-----|--------------------|
| Kibana (ELK Logs) | http://localhost:5601 | No auth |
| Elasticsearch | http://localhost:9200 | No auth |
| Prometheus | http://localhost:9090 | No auth |
| Grafana | http://localhost:3000 | admin / admin |
| Loki | http://localhost:3100 | No auth |

## 🔧 Configuration

### Elasticsearch Configuration
- Single-node cluster
- Security disabled (for development)
- Java heap: 512MB
- Persisted data volume

### Kibana Configuration
- Connects to Elasticsearch at port 9200
- Automatic index pattern creation
- Pre-configured for log analysis

### Prometheus Configuration
- Scrape interval: 15 seconds
- Evaluation interval: 15 seconds
- Metrics retention: 15 days

### Grafana Configuration
- Admin password: admin
- Auto-provisioned Prometheus datasource
- Pre-built dashboards available

### Loki Configuration
- Log retention: 720 hours (30 days)
- Ingestion rate: 10MB/s
- Automatic log labeling

## 📝 Sending Logs

### Via Logstash (ELK Stack)
```bash
echo "Your log message" | nc localhost 5000
```

### Via Docker Container Logs
Loki automatically ships Docker container logs via Promtail.

## 📊 Creating Dashboards

### In Grafana
1. Go to http://localhost:3000
2. Login with admin/admin
3. Add Prometheus datasource
4. Create new dashboard
5. Add metrics panels

### In Kibana
1. Go to http://localhost:5601
2. Create index pattern: logstash-*
3. Go to Discover tab
4. Start analyzing logs

## 🛑 Stopping Services

```bash
docker-compose down
```

## 🧹 Complete Cleanup

```bash
docker-compose down -v
```

## 🔍 Troubleshooting

### Elasticsearch not starting
- Check disk space: `df -h`
- Increase VM max map count: `sysctl -w vm.max_map_count=262144`

### Services stuck on startup
- Check logs: `docker-compose logs [service-name]`
- Restart service: `docker-compose restart [service-name]`

### High memory usage
- Reduce Elasticsearch heap: Modify ES_JAVA_OPTS in docker-compose.yml
- Adjust Grafana memory limit

## 📚 Additional Resources
- [Elasticsearch Documentation](https://www.elastic.co/guide/en/elasticsearch/reference/current/index.html)
- [Prometheus Docs](https://prometheus.io/docs/)
- [Grafana Docs](https://grafana.com/docs/grafana/latest/)
- [Loki Docs](https://grafana.com/docs/loki/latest/)

## 📄 License
MIT License - See LICENSE file
