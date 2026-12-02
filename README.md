# Project-03: AWS Infrastructure Automation with Terraform and GitHub Actions

Provisions AWS infrastructure with Terraform and deploys it through a GitHub Actions pipeline with a manual approval gate.

## Workflow

GitHub push -> Format -> Init -> Validate -> Plan -> Plan artifact -> Manual approval -> Apply -> Outputs -> Validation

## Infrastructure

- VPC with two public subnets (two Availability Zones)
- Internet Gateway, public route table and associations
- Security group (HTTP port 80 only)
- EC2 instance running Nginx (installed through User Data)
- Elastic IP
- S3 bucket (versioning, encryption, public access blocked)
- IAM role and instance profile for EC2 (least privilege, one bucket only)

## Structure
.
├── .github/workflows/terraform.yml
├── modules/
│ ├── networking/
│ └── compute/
├── main.tf
├── variables.tf
├── outputs.tf
├── backend.tf
├── providers.tf
└── terraform.tfvars

## Remote state and locking

State is stored in an S3 bucket (versioned, encrypted, not public) with S3 native locking (`use_lockfile = true`). State files are excluded by `.gitignore`.

## Security

- No hardcoded AWS credentials: GitHub Actions authenticates to AWS using OIDC and a role limited to this repository.
- EC2 role can access only the application bucket.
- Security group allows only HTTP (port 80).
- Note: the GitHub deployment role uses broad managed policies for this learning project; production should use narrower custom policies.

## Variables

aws_region, environment, vpc_cidr, subnet_cidrs, instance_type, ami_id, bucket_name

## Outputs

vpc_id, ec2_instance_id, elastic_ip, application_url, s3_bucket_name

## Pipeline

1. Push to `main` triggers the workflow.
2. The plan job runs `terraform fmt -check`, `init`, `validate` and `plan`, then uploads the plan as an artifact.
3. The apply job waits for approval through the `production` environment.
4. After approval, the saved plan is applied, outputs are printed, and AWS resources and the web server are validated.

## Application URL

http://http://44.208.44.32/
