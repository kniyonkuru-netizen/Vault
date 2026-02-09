#!/bin/bash

VAULT_DIR="secure_vault"

# Check if secure_vault exists
if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist."
    exit 1
fi

# Function to handle permission updates
update_permission() {
    local file="$1"
    local default_perm="$2"

    echo
    echo "Current permission for $file:"
    ls -l "$VAULT_DIR/$file"

    read -p "Do you want to update the permission for $file? (y/n): " choice

    if [[ "$choice" == "y" || "$choice" == "Y" ]]; then
        read -p "Enter new permission (press Enter for default $default_perm): " new_perm

        if [ -z "$new_perm" ]; then
            chmod "$default_perm" "$VAULT_DIR/$file"
            echo "Default permission $default_perm applied to $file"
        else
            chmod "$new_perm" "$VAULT_DIR/$file"
            echo "Permission $new_perm applied to $file"
        fi
    else
        echo "Permission for $file left unchanged"
    fi
}

# Apply function to each file
update_permission "keys.txt" 600
update_permission "secrets.txt" 640
update_permission "logs.txt" 644

# Display final permissions
echo
echo "Final file permissions:"
ls -l "$VAULT_DIR"
