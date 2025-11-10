#!/bin/bash

echo "Configure..."
docker exec config /scripts/config-init.sh

sleep 5
docker exec shard1 /scripts/shard1-init.sh

sleep 5
docker exec shard2 /scripts/shard2-init.sh

sleep 5
docker exec router /scripts/router-init.sh
