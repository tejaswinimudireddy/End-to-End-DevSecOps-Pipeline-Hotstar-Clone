
#!/bin/bash

set -e

echo "Starting Terraform plan..."

if ! command -v terraform &> /dev/null; then
    echo "Terraform is not installed."
    exit 1
fi

if [ ! -d "terraform" ]; then
    echo "Terraform directory not found."
    exit 1
fi

cd terraform

echo "Initializing Terraform..."
terraform init

echo "Creating Terraform execution plan..."
terraform plan -out=tfplan

echo ""
echo "Terraform plan generated successfully!"
echo "Review the plan before applying any changes."
