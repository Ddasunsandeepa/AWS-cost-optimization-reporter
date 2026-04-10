#!/bin/bash

# Author: Dasun
# Description: AWS Resource Tracker & Cost Optimization Script

set -e
set -o pipefail

DATE=$(date +%F)
REPORT="reports/aws_report_$DATE.txt"

mkdir -p reports

echo "AWS Resource Report - $DATE" > $REPORT
echo "---------------------------------" >> $REPORT

# S3 Buckets
echo -e "\n S3 Buckets:" >> $REPORT
aws s3 ls >> $REPORT

# EC2 Instances (Running only)
echo -e "\n EC2 Instances (Running):" >> $REPORT
aws ec2 describe-instances \
  --query "Reservations[].Instances[?State.Name=='running'].InstanceId" \
  --output text >> $REPORT

# Lambda Functions
echo -e "\n Lambda Functions:" >> $REPORT
aws lambda list-functions \
  --query "Functions[].FunctionName" \
  --output text >> $REPORT

# IAM Users
echo -e "\n IAM Users:" >> $REPORT
aws iam list-users \
  --query "Users[].UserName" \
  --output text >> $REPORT

mail -s "AWS Daily Report" ddswilathgamuwa@gmail.com < $REPORT
exec > logs.txt 2>&1
echo -e "\n Report generated: $REPORT"