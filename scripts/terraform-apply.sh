
#!/bin/bash

set -e

echo "Starting Terraform deployment..."

if ! command -v terraform &> /dev/null; then
    echo "Terraform is not installed."
    exit 1
fi

if [ ! -f "terraform/tfplan" ]; then
    echo "Terraform plan not found."
    echo "Run scripts/terraform-plan.sh first."
    exit 1
fi

cd terraform

echo "Applying reviewed Terraform plan..."
terraform apply tfplan

echo ""
echo "Terraform deployment completed!"

echo "Displaying infrastructure outputs..."
terraform output
