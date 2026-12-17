#!/bin/bash
# fix_services.sh

echo "🔧 Fixing Redis and Prometheus..."

# 1. Fix Redis
echo "📦 Fixing Redis..."
docker-compose stop redis
docker-compose rm -f redis
docker volume rm rwanda-administrative-structure-api_redis_data 2>/dev/null || true
docker-compose up -d redis

# 2. Fix Prometheus
echo "📦 Fixing Prometheus..."
mkdir -p prometheus

cat > prometheus/prometheus.yml << 'EOF'
global:
  scrape_interval: 15s
  evaluation_interval: 15s

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']
  - job_name: 'django'
    static_configs:
      - targets: ['web:8000']
  - job_name: 'postgresql'
    static_configs:
      - targets: ['postgres_exporter:9187']
  - job_name: 'redis'
    static_configs:
      - targets: ['redis_exporter:9121']
  - job_name: 'node'
    static_configs:
      - targets: ['node_exporter:9100']
  - job_name: 'cadvisor'
    static_configs:
      - targets: ['cadvisor:8080']
EOF

docker-compose stop prometheus
docker-compose rm -f prometheus
docker-compose up -d prometheus

# 3. Wait for services to be healthy
echo "⏳ Waiting for services..."
sleep 10

# 4. Check status
echo "📊 Service Status:"
docker-compose ps redis prometheus

# 5. Show logs
echo "📝 Redis Logs:"
docker logs rwanda-redis | tail -10

echo "📝 Prometheus Logs:"
docker logs rwanda-prometheus | tail -10

echo "✅ Done!"