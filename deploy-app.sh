#!/bin/bash

set -euo pipefail

echo "ECR_URL : $1"
echo "IMAGE_TAG : $2"

ECR_URL="$1"
IMAGE_TAG="$2"
ECR_REGISTRY="${ECR_URL%/*}"
API_IMAGE="${ECR_URL}:${IMAGE_TAG}"

cd compose/aws/web

aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin "${ECR_REGISTRY}"

sed -i "s|^API_IMAGE[[:space:]]*=.*|API_IMAGE=${API_IMAGE}|" .env

docker compose pull api
docker compose up -d --no-build --no-deps api