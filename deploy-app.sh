#!/bin/bash

set -euo pipefail

ECR_URL="$1"
IMAGE_TAG="$2"
ECR_REGISTRY="${ECR_URL%/*}"
API_IMAGE="${ECR_URL}:${IMAGE_TAG}"

cd compose/aws/web

# Save previous image
OLD_API_IMAGE=$(grep -oP '^API_IMAGE\s*=\s*\K.*' .env || true)

if [ -z "$OLD_API_IMAGE" ]; then
    echo "Failed to retrieve previous image"
    exit 1
fi

echo "OLD_API_IMAGE: $OLD_API_IMAGE"
echo "NEW_API_IMAGE: $API_IMAGE"

# ECR login
aws ecr get-login-password --region us-east-1 \
    | docker login --username AWS --password-stdin "$ECR_REGISTRY"

# Health check
health_check() {
    if ! curl -f --retry 5 --retry-delay 2 \
        --retry-connrefused --max-time 5 \
        http://localhost/api/health; then

        echo "Application health check failed"
        return 1
    fi

    if ! curl -f --retry 5 --retry-delay 2 \
        --retry-connrefused --max-time 5 \
        http://localhost/api/db; then

        echo "Database health check failed"
        return 1
    fi

    return 0
}

# Deploy new image
deploy() {
    sed -i "s|^API_IMAGE[[:space:]]*=.*|API_IMAGE=${API_IMAGE}|" .env || return 1

    docker compose pull api || return 1
    docker compose up -d --no-build --no-deps api || return 1

    health_check
}

# Rollback
rollback() {
    echo "Rolling back to $OLD_API_IMAGE"

    sed -i "s|^API_IMAGE[[:space:]]*=.*|API_IMAGE=${OLD_API_IMAGE}|" .env || return 1

    docker compose pull api || return 1
    docker compose up -d --no-build --no-deps api || return 1

    health_check
}

# Execute deployment
if ! deploy; then
    echo "Deployment failed"

    if rollback; then
        echo "Rollback successful"
    else
        echo "Rollback failed"
    fi

    exit 1
fi

echo "Deployment successful"

