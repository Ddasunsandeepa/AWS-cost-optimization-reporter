# AWS Cost Optimization Reporter (DevOps Automation)

## Project Overview

This project demonstrates a real-world DevOps solution to a common cloud problem:

Developers create AWS resources and forget to remove them  
This leads to unnecessary cloud costs

This script automates **resource tracking and reporting** to help identify active resources and improve cost efficiency.

---

## Problem Statement

In cloud environments like AWS:

- EC2 instances may be left running
- S3 buckets may remain unused
- Lambda functions and IAM users may accumulate

Without visibility, organizations continue paying for unused resources.

---

## Solution

This project provides an automated Bash script that:

- Fetches AWS resources using AWS CLI
- Generates a structured daily report
- Helps track infrastructure usage
- Supports cost optimization efforts

---

## Features

- Lists all S3 buckets
- Detects running EC2 instances
- Lists Lambda functions
- Lists IAM users
- Generates timestamped reports
- Supports automation using cron jobs
- Uses safe scripting practices (`set -e`, `pipefail`)

---

## Project Structure

```
aws-cost-optimization-reporter/
│
├── scripts/
│ └── aws_report.sh
│
├── reports/
│ └── aws_report_<date>.txt
│
├── docs/
│ └── architecture.md
│
├── README.md
└── .gitignore

```

---

## How to Run

### 1️.Prerequisites

- AWS CLI installed
- AWS credentials configured (`aws configure`)
- Bash environment (Linux / Ubuntu recommended)

---

### 2️. Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/aws-cost-optimization-reporter.git
cd aws-cost-optimization-reporter
```

### Run Script

```bash
chmod +x scripts/aws_report.sh
./scripts/aws_report.sh
```

## Sample Output

```bash
AWS Resource Report - 2026-04-10
 S3 Buckets:
my-bucket
logs-bucket

EC2 Instances (Running):
i-1234567890

Lambda Functions:
processOrders

IAM Users:
admin
developer

```

## Automation with Cron

To run the script daily:

```bash
crontab -e

Add:
0 18 * * * /home/ubuntu/aws-cost-optimization-reporter/scripts/aws_report.sh

```

## Key DevOps Concepts

- Infrastructure visibility
- Cost optimization (FinOps)
- Automation using cron jobs
- AWS CLI integration
- Bash scripting best practices

---

## Future Enhancements

- Detect unused or stopped EC2 instances
- Send reports via email or Slack
- Build dashboard for visualization
- Convert to Terraform (Infrastructure as Code)

---

## Architecture

Detailed architecture available in:  
`docs/architecture.md`

---

## Author

**Dasun Sandeepa**  
DevOps Enthusiast
