#!/bin/bash

###
# Инициализируем бд
###

mongosh --port $CONFIG_PORT <<EOF
rs.initiate(
  {
    _id : "config_server",
       configsvr: true,
    members: [
      { _id : 0, host : "config:$CONFIG_PORT" }
    ]
  }
);
exit();
EOF