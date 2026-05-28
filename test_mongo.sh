#!/bin/bash
pkill -f mongod 2>/dev/null || true
sleep 2
rm -f /home/ubuntu/epaxos/mongodb_data/mongod.lock /home/ubuntu/epaxos/mongodb_data/WiredTiger.lock /home/ubuntu/epaxos/logs/mongod.log 2>/dev/null || true
mkdir -p /home/ubuntu/epaxos/mongodb_data /home/ubuntu/epaxos/logs
nohup mongod --port 27017 --replSet epaxosrs --dbpath /home/ubuntu/epaxos/mongodb_data --bind_ip 0.0.0.0 --logpath /home/ubuntu/epaxos/logs/mongod.log --logappend </dev/null > /home/ubuntu/epaxos/logs/mongod.out 2>&1 &
sleep 1
pgrep -f mongod