#!/bin/bash

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
output_file="$(dirname "$0")/../logs/disk_usage_$timestamp.txt"

df -h > $output_file
echo "Disk usage recorded at $timestamp" >> $output_file
