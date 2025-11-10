#!/bin/bash

###
# Инициализируем бд
###

mongosh --port $ROUTER_PORT <<EOF
sh.addShard( "shard1/shard1:$SHARD1_PORT");
sh.addShard( "shard2/shard2:$SHARD2_PORT");

sh.enableSharding("$MONGODB_DATABASE_NAME");
sh.shardCollection("$MONGODB_DATABASE_NAME.helloDoc", { "name" : "hashed" } )

use somedb;

for(var i = 0; i < 1000; i++) db.helloDoc.insertOne({age:i, name:"ly"+i});
exit();
EOF