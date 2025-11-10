#!/bin/bash

redis-cli --cluster create   \
REDIS1_1_IP:$REDIS_PORT   \
REDIS1_2_IP:$REDIS_PORT   \
REDIS1_3_IP:$REDIS_PORT   \
REDIS2_1_IP:$REDIS_PORT   \
REDIS2_2_IP:$REDIS_PORT   \
REDIS2_3_IP:$REDIS_PORT   \
--cluster-replicas 1 
