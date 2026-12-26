
#!/bin/bash

set -e

echo "Starting Terraform validation..."

if ! command -v terraform &> /dev/null; then
    echo "Terraform is not installed."
    exit 1
fi

if [ ! -d "terraform" ]; then
    echo "Terraform directory not found."
    exit 1
fi

cd terraform

echo "Checking Terraform formatting..."
terraform fmt -check -recursive

echo "Initializing Terraform..."
terraform init -backend=false

echo "Validating Terraform configuration..."
terraform validate

echo "Terraform validation completed successfully!"
