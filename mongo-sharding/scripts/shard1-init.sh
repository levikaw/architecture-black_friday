#!/bin/bash

mongosh --port $SHARD1_PORT <<EOF
rs.initiate(
    {
      _id : "shard1",
      members: [
        { _id : 0, host : "shard1:$SHARD1_PORT" },
      ]
    }
);
exit();
EOF
