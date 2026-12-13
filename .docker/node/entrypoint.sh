#!/bin/bash
set -e

cd /opt/app

exec "$@"

if [ "$NODE_ENV" = "production" ]; then
    echo "Запуск в продакшн-режиме"
    exec yarn start
else
    echo "Запуск в dev-режиме"
    exec yarn dev
fi
