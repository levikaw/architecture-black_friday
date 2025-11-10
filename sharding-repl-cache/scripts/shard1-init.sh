#!/bin/bash

mongosh --port $SHARD1_PORT <<EOF
rs.initiate(
    {
      _id : "shard1",
      members: [
        { _id : 0, host : "shard1:$SHARD1_PORT" },
        {_id: 1, host: "repl1_1:$REPL1_1_PORT"},
        {_id: 2, host: "repl1_2:$REPL1_2_PORT"},
        {_id: 3, host: "repl1_3:$REPL1_3_PORT"},
      ]
    }
);
exit();
EOF
