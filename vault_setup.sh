#!/bin/bash

# Create secure_vault directory in the user's home
mkdir -p secure_vault

# Create files with welcome messages using I/O redirection
echo "Welcome to the Secure Vault - Keys File" > secure_vault/keys.txt
echo "Welcome to the Secure Vault - Secrets File" > secure_vault/secrets.txt
echo "Welcome to the Secure Vault - Logs File" > secure_vault/logs.txt

# Print success message
echo "Secure Vault setup completed successfully!"

# List files in long format
ls -l secure_vault
