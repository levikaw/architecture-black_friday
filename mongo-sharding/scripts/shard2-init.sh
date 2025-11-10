#!/bin/bash

mongosh --port $SHARD2_PORT <<EOF
rs.initiate(
    {
      _id : "shard2",
      members: [
       { _id : 1, host : "shard2:$SHARD2_PORT" }
      ]
    }
);
exit();
EOF