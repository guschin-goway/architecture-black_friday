#!/bin/bash

echo "Ожидание старта mongos..."

# Ждём, пока mongos станет доступен
until mongosh --host mongos_router --port 27020 --eval "db.adminCommand('ping')" >/dev/null 2>&1; do
  sleep 2
done

echo "mongos готов, выполняем инициализацию..."

mongosh --host mongos_router --port 27020 <<EOF
sh.addShard("shard1/shard1:27018");
sh.addShard("shard2/shard2:27019");

sh.enableSharding("somedb");
sh.shardCollection("somedb.helloDoc", { "name" : "hashed" });

use somedb;
var currentCount = db.helloDoc.countDocuments();
var targetCount = 1000;

if (currentCount < targetCount) {
    for (var i = currentCount; i < targetCount; i++) {
        db.helloDoc.insert({age: i, name: "ly" + i});
    }
}
print("Текущее количество документов в helloDoc:", db.helloDoc.countDocuments());
EOF

echo "✅ Инициализация завершена."
