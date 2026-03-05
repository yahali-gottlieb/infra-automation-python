#!/bin/bash

set -e

LOG_FILE="logs/provisioning.log"
PACKAGE="nginx"

mkdir -p logs

log_info() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') INFO    [BASH] $1" >> "$LOG_FILE"
}

log_error() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') ERROR   [BASH] $1" >> "$LOG_FILE"
}

trap 'log_error "Command failed at line $LINENO"; exit 1' ERR

log_info "--- Provisioning Started for package: $PACKAGE ---"

if dpkg -l | grep -qw "$PACKAGE"; then
    log_info "$PACKAGE is already installed. Skipping installation."
else
    log_info "Installing $PACKAGE..."
    sudo apt-get update -y >> "$LOG_FILE" 2>&1
    sudo apt-get install -y "$PACKAGE" >> "$LOG_FILE" 2>&1
    log_info "Successfully installed $PACKAGE."
fi

log_info "Starting and enabling $PACKAGE service..."
sudo systemctl start "$PACKAGE" >> "$LOG_FILE" 2>&1
sudo systemctl enable "$PACKAGE" >> "$LOG_FILE" 2>&1

log_info "--- Provisioning Completed Successfully for $PACKAGE ---"