#!/bin/bash

if [ "$1" == "start" ]; then
    docker-compose up -d
    echo "✅ All servers started!"
    echo "🔗 Nginx: http://localhost:8080"
    echo "🔗 Apache: http://localhost:8081"
    echo "🔗 Flask: http://localhost:5000"
    echo "🔗 Dashboard: http://localhost:8082"
elif [ "$1" == "stop" ]; then
    docker-compose down
    echo "🛑 All servers stopped!"
else
    echo "Usage: ./run_servers.sh start|stop"
fi

