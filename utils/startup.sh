# Get the absolute path of the script directory

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# First create an external network to enable connections between docker groups

docker network create solo-hadoop

cd "${SCRIPT_DIR}/../server/master"
docker-compose up -d

cd "${SCRIPT_DIR}/../server/worker1"
docker-compose up -d

cd "${SCRIPT_DIR}/../server/worker2"
docker-compose up -d