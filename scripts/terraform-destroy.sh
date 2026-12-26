
#!/bin/bash

set -e

echo "WARNING: This will destroy Terraform-managed AWS resources!"

read -r -p "Are you sure you want to continue? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "Terraform destroy cancelled."
    exit 0
fi

if ! command -v terraform &> /dev/null; then
    echo "Terraform is not installed."
    exit 1
fi

if [ ! -d "terraform" ]; then
    echo "Terraform directory not found."
    exit 1
fi

cd terraform

echo "Destroying AWS infrastructure..."
terraform destroy

echo "Terraform destroy operation completed."
