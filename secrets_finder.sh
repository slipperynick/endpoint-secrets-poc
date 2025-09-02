#!/bin/bash
# This script continuously monitors running processes for specific secrets in their command-line options.

SECRETS=("secret" "token" "HUMAN" "API_TOKEN" "API_KEY" "SECRET_KEY" "ACCESS_TOKEN" "AUTH_TOKEN" "API_SECRET" "PASSWORD" "azureBlobToken" "clientSecret")  # Replace with your desired secrets

while true; do
  for SECRET in "${SECRETS[@]}"; do
    # Get the list of process IDs (PIDs) for processes containing the secret
    PIDS=$(pgrep -f "$SECRET")

    if [ -n "$PIDS" ]; then
      # Secret found in process command-line options
      echo "Secret '$SECRET' found in processes:"
      ps -wwp "$PIDS" -o pid,ppid,command
    fi
  done

  sleep 1  # Adjust the interval between checks as needed
done
