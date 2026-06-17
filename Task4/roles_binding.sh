#!/usr/bin/env bash
set -e

echo "Привязка ролей..."

kubectl apply -f rolebinding.yaml

echo "Привязка ролей завершена"