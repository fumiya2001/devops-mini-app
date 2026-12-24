#!/bin/bash

set -e

# create AWS infrastructure
terraform -chdir=terraform/aws init
terraform -chdir=terraform/aws apply -auto-approve -input=false

# get the public IP of the EC2 instance
#EC2_INSTANCE_ID=$(terraform -chdir=terraform/aws output -raw instance_id)
#ANSIBLE_SSM_BUCKET=$(terraform -chdir=terraform/aws output -raw ansible_ssm_bucket)

web_instance_ip=$(terraform -chdir=terraform/aws output -raw web_instance_ip)
db_instance_ip=$(terraform -chdir=terraform/aws output -raw db_instance_ip)
ECR_URL=$(terraform -chdir=terraform/ecr output -raw devops_ecr_repository_url)
ECR_REGISTRY=${ECR_URL%/*}

IMAGE_TAG="6be6203e3d02bd7acd632818e74138ca2db45498"

API_IMAGE="$ECR_URL:$IMAGE_TAG"
# run ansible
ansible-playbook -i ansible/inventory.yml ansible/setup.yml --extra-vars "web_public_ip=$web_instance_ip db_private_ip=$db_instance_ip API_IMAGE=$API_IMAGE ECR_REGISTRY=$ECR_REGISTRY" --ask-vault-pass