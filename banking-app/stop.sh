#!/bin/bash
set -e

echo "=========================================="
echo "  Banking Application - Shutdown Script"
echo "=========================================="

echo "Stopping all services..."
docker-compose down

echo ""
echo "All services stopped successfully!"
echo ""
echo "To clean up volumes (remove all data):"
echo "  docker-compose down -v"
