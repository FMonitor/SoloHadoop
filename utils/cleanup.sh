#!/bin/bash

# Get the absolute path of the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Stopping and removing all Hadoop containers..."

# Stop and remove containers from all compose files
cd "${SCRIPT_DIR}/../server/master"
docker-compose down

cd "${SCRIPT_DIR}/../server/worker1"
docker-compose down

cd "${SCRIPT_DIR}/../server/worker2"
docker-compose down

# Remove the external network
echo "Removing solo-hadoop network..."
docker network rm solo-hadoop 2>/dev/null || echo "Network solo-hadoop not found or already removed"

echo "Cleanup completed!"