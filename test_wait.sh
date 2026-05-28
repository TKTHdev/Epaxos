#!/bin/bash
SSH_KEY="/home/tkt/.ssh/tani.pem"
USER="ubuntu"
SSH_OPTS=(-i "$SSH_KEY" -o BatchMode=yes -o ConnectTimeout=10)

remote_exec() {
    local host=$1
    shift
    ssh "${SSH_OPTS[@]}" "$USER@$host" "$*"
}

wait_for_mongo_ready() {
    local host=$1
    local label=$2
    local attempt

    for attempt in $(seq 1 5); do
        if remote_exec "$host" "mongosh --quiet --eval 'db.adminCommand({ ping: 1 })'"; then
            echo "Success on $host"
            return 0
        fi
        sleep 1
    done

    echo "  Warning: MongoDB readiness timed out on $label ($host)"
    return 1
}

wait_for_mongo_ready "192.168.73.93" "server0"