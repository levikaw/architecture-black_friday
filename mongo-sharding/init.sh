#!/bin/bash

docker-compose --profile db up -d 

echo "Db containers started"

./scripts/start-db.sh

docker-compose --profile app up -d 

echo "App container started"
