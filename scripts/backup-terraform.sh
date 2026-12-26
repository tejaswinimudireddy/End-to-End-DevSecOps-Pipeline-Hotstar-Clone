
#!/bin/bash

set -e

echo "Starting Terraform backup..."

# Create backup directory
BACKUP_DIR="backups/terraform"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/terraform-backup-$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

# Move to Terraform directory
if [ ! -d "terraform" ]; then
    echo "Terraform directory not found."
    exit 1
fi

# Back up configuration files (excluding secrets and state)
tar -czf "$BACKUP_FILE" \
    --exclude="*.tfstate*" \
    --exclude="*.tfvars" \
    -C . terraform

echo "Terraform configuration backup completed!"
echo "Backup saved at: $BACKUP_FILE"
echo "Note: Terraform state and secret variable files are excluded."
