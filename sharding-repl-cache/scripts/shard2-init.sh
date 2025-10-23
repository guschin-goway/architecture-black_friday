#!/bin/bash

echo "⏳ Ожидаем запуск shard2..."
until mongosh --host shard2_primary --port 27019 --eval "db.adminCommand('ping')" >/dev/null 2>&1; do
    sleep 2
done

echo "✅ Инициализируем ReplicaSet shard2..."
mongosh --host shard2_primary --port 27019 <<EOF
rs.initiate(
    {
        _id : "shard2",
        members: [
            { _id : 0, host : "shard2_primary:27019" },
            { _id : 1, host : "shard2_secondary1:27019" },
            { _id : 2, host : "shard2_secondary2:27019" }
        ]
    }
);
EOF

echo "✅ Реплика-сет shard2 готов."
