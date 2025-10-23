#!/bin/bash

echo "⏳ Ожидаем запуск configSrv..."
until mongosh --host configSrv --port 27017 --eval "db.adminCommand('ping')" >/dev/null 2>&1; do
    sleep 2
done

echo "✅ Инициализируем ReplicaSet config_server..."
mongosh --host configSrv --port 27017 <<EOF
rs.initiate({
    _id : "config_server",
    configsvr: true,
    members: [
        { _id : 0, host : "configSrv:27017" }
    ]
});
EOF

echo "✅ Реплика-сет config_server готов."
