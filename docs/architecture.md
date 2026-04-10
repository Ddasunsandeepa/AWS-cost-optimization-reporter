# AWS Cost Optimization Reporter - Architecture

## Overview

This project is designed to automate **AWS resource tracking and reporting** to support cost optimization.

It follows a simple but powerful DevOps workflow:

**Data Collection → Processing → Reporting → Automation**

---

## 1. AWS Resource Layer

The system interacts with AWS services using the AWS CLI.

### Resources Tracked:

- EC2 Instances (running)
- S3 Buckets
- Lambda Functions
- IAM Users

### How It Works:

The script executes AWS CLI commands such as:

```bash
aws ec2 describe-instances
aws s3 ls
aws lambda list-functions
aws iam list-users
```

These commands fetch real-time data from AWS.

## 2. Processing Layer (Bash Script)

The core logic is implemented in:

`scripts/aws_report.sh`

### Responsibilities:

- Execute AWS CLI commands
- Filter and extract relevant data using:
  - `--query` (AWS CLI filtering)
- Format output into readable structure
- Handle errors safely using:
  - `set -e`
  - `set -o pipefail`

---

## 3. Reporting Layer

The processed data is stored as a report file:

`reports/aws_report_<date>.txt`

### Report Includes:

- List of S3 buckets
- Running EC2 instances
- Lambda functions
- IAM users

Each report is timestamped for daily tracking.

---

## 4. Automation Layer (Cron Jobs)

Automation is achieved using Linux cron jobs.

### Workflow:

- Cron triggers script at scheduled time
- Script runs automatically
- New report is generated
- Reports accumulate for analysis

### Example Cron Job:

```bash
0 18 * * * /home/ubuntu/aws-cost-optimization-reporter/scripts/aws_report.sh
```

Runs daily at 6 PM.

## 5. End-to-End Workflow

1️ AWS CLI fetches resource data  
2️ Bash script processes and formats data  
3️ Report file is generated  
4️ Cron automates execution  
5️ User reviews reports for cost optimization

---

## 6. DevOps & FinOps Perspective

This project demonstrates:

- DevOps: Automation & scripting
- FinOps: Cost visibility & optimization
- Observability: Resource tracking

Helps identify:

- Unused or idle resources
- Opportunities to reduce cloud costs

---

## 7. Future Enhancements

- Detect stopped or unused EC2 instances
- Send reports via Email or Slack
- Visualize data using dashboards
- Replace AWS CLI with Terraform or SDK automation

---

## Conclusion

This architecture demonstrates how DevOps engineers:

- Automate cloud resource tracking
- Improve visibility into infrastructure
- Support cost optimization strategies

A simple script, when automated, becomes a powerful **cost-control system**.
