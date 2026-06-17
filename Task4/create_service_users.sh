#!/bin/bash
# Создание учебных пользователей в виде ServiceAccount для Minikube)

set -e

echo "Создание пользовательского пространства кластера..."

kubectl create namespace users-workspace --dry-run=client -o yaml | kubectl apply -f -

echo "Создание Service Account пользователей в пользовательском пространстве"

kubectl create serviceaccount reader-user -n users-workspace --dry-run=client -o yaml | kubectl apply -f -
kubectl create serviceaccount support-user -n users-workspace --dry-run=client -o yaml | kubectl apply -f -

echo "Создание административных Service Account пользователей в пространстве кластера"
kubectl create serviceaccount admin-user -n kube-system --dry-run=client -o yaml | kubectl apply -f -
kubectl create serviceaccount devops-user -n kube-system --dry-run=client -o yaml | kubectl apply -f -
kubectl create serviceaccount root-user -n kube-system --dry-run=client -o yaml | kubectl apply -f -

echo "Создание учебных пользователей завершено."