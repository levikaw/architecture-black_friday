#!/bin/bash

mongosh --port $SHARD2_PORT <<EOF
rs.initiate(
    {
      _id : "shard2",
      members: [
       { _id : 0, host : "shard2:$SHARD2_PORT" },
        {_id: 1, host: "repl2_1:$REPL2_1_PORT"},
        {_id: 2, host: "repl2_2:$REPL2_2_PORT"},
        {_id: 3, host: "repl2_3:$REPL2_3_PORT"},
      ]
    }
);
exit();
EOF