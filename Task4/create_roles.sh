#!/usr/bin/env bash

set -e

echo "Применение ролей..."

kubectl apply -f role.yaml

echo "Применение ролей завершено"