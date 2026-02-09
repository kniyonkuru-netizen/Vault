#!/bin/bash

VAULT_DIR="secure_vault"
REPORT_FILE="$VAULT_DIR/vault_report.txt"

# Check if secure_vault exists
if [ ! -d "$VAULT_DIR" ]; then
    echo "Error: secure_vault directory does not exist."
    exit 1
fi

# Clear or create report file
> "$REPORT_FILE"

echo "===== Secure Vault Monitoring Report =====" >> "$REPORT_FILE"
echo "Generated on: $(date)" >> "$REPORT_FILE"
echo "------------------------------------------" >> "$REPORT_FILE"

for file in "$VAULT_DIR"/*; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        size=$(stat -c %s "$file")
        modified=$(stat -c %y "$file")
        perms=$(stat -c %a "$file")

        echo "File Name        : $filename" >> "$REPORT_FILE"
        echo "Size (bytes)     : $size" >> "$REPORT_FILE"
        echo "Last Modified    : $modified" >> "$REPORT_FILE"
        echo "Permissions      : $perms" >> "$REPORT_FILE"

        # Check for insecure permissions (more open than 644)
        if [ "$perms" -gt 644 ]; then
            echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT_FILE"
        fi

        echo "------------------------------------------" >> "$REPORT_FILE"
    fi
done

echo "Vault monitoring report created successfully at:"
echo "$REPORT_FILE"
