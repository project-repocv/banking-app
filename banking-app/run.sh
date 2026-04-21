#!/bin/bash
set -e

echo "=========================================="
echo "  Banking Application - Startup Script"
echo "=========================================="

# Check if .env exists
if [ ! -f .env ]; then
    echo "Warning: .env file not found. Using .env.example values..."
    cp .env.example .env 2>/dev/null || true
fi

echo "Building and starting services..."
docker-compose up --build -d

echo ""
echo "Waiting for services to initialize (60 seconds)..."
sleep 60

echo ""
echo "=========================================="
echo "  Services Started Successfully!"
echo "=========================================="
echo ""
echo "Access Points:"
echo "  - Frontend Dashboard: http://localhost"
echo "  - Auth Service Swagger: http://localhost:8081/swagger-ui.html"
echo "  - Account Service Swagger: http://localhost:8082/swagger-ui.html"
echo "  - Transaction Service Swagger: http://localhost:8083/swagger-ui.html"
echo "  - Prometheus: http://localhost:9090"
echo "  - Grafana: http://localhost:3000 (admin/admin123)"
echo "  - RabbitMQ Management: http://localhost:15672 (rabbit_user/rabbit_secure_pass)"
echo ""
echo "To stop: ./stop.sh"
