#!/bin/bash
# Copie les journaux CloudTrail de ton bucket sur ton PC
set -e
cd ~/aws-detection-response/terraform/socle
BUCKET=$(terraform output -raw bucket_logs)
aws s3 sync "s3://$BUCKET/AWSLogs" ~/logs-cloudtrail --exclude "*Digest*"
