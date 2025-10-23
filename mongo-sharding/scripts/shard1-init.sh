#!/bin/bash

echo "⏳ Ожидаем запуск shard1..."
until mongosh --host shard1 --port 27018 --eval "db.adminCommand('ping')" >/dev/null 2>&1; do
  sleep 2
done

echo "✅ Инициализируем ReplicaSet shard1..."
mongosh --host shard1 --port 27018 <<EOF
rs.initiate(
  {
    _id : "shard1",
    members: [
      { _id : 0, host : "shard1:27018" }
    ]
  }
);
EOF

echo "✅ Реплика-сет shard1 готов."