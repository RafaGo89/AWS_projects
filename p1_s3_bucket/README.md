# AWS S3 Bucket with Terraform

A learning project that uses Terraform to create an Amazon S3 bucket, block public access, and upload every file found in the local `uploads/` directory.

## What It Creates

- An S3 bucket in the selected AWS Region.
- Tags for the bucket name and environment.
- A public access block that prevents public ACLs and policies.
- S3 objects for files inside `uploads/`, preserving each relative file path.
- Terraform outputs for the bucket name, Region, uploaded object keys, and console URL.

## Architecture

```mermaid
flowchart LR
    User[Local files in uploads/] --> Terraform
    Terraform --> Bucket[S3 bucket]
    Bucket --> Private[Public access blocked]
    Terraform --> Objects[S3 objects]
    Objects --> Bucket
```

## How It Works

Terraform reads the configuration in `main.tf` and `variables.tf`. The `aws_s3_bucket` resource creates the bucket; the public access block adds the default protections; and `aws_s3_object` uses `fileset()` to discover and upload each file.

For every local file, Terraform:

1. Uses its relative path as the S3 object key.
2. Calculates an ETag with `filemd5()` to detect changes.
3. Detects common file types and sets the appropriate `Content-Type`.

The AWS provider version is constrained to the 6.x major release.

## Project Structure

```text
.
├── main.tf             # AWS provider and S3 resources
├── variables.tf        # Input variables and defaults
├── outputs.tf          # Values displayed after apply
├── uploads/            # Files copied to the S3 bucket
└── diagram/            # Architecture diagram
```

## Requirements

- Terraform 1.x
- AWS CLI v2
- An AWS account
- AWS credentials with permission to manage S3 buckets and objects
- Network access to the AWS APIs

Example S3 permissions include `s3:CreateBucket`, `s3:GetBucketLocation`, `s3:PutObject`, `s3:DeleteObject`, `s3:ListBucket`, and `s3:PutBucketPublicAccessBlock`.

> [!IMPORTANT]
> S3 bucket names must be globally unique across AWS. Change `bucket_name` before creating the bucket.

## Configure AWS Credentials

The project can authenticate through environment variables exported in the current terminal:

```bash
export AWS_ACCESS_KEY_ID="YOUR_ACCESS_KEY_ID"
export AWS_SECRET_ACCESS_KEY="YOUR_SECRET_ACCESS_KEY"
export AWS_DEFAULT_REGION="us-east-1"
```

Verify that the credentials work:

```bash
aws sts get-caller-identity
```

Alternatively, configure a named profile:

```bash
aws configure
aws configure list
```

Do not commit access keys or secrets to Git.

## Configure the Project

The default values are declared in `variables.tf`. To override them, create a `terraform.tfvars` file:

```hcl
aws_region  = "us-east-1"
bucket_name = "my-globally-unique-bucket-name"
environment = "dev"
```

Add files that should be uploaded to the `uploads/` directory.

## Run the Project

From the project directory:

```bash
cd your/local/environment

terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

Review the plan before applying it. Terraform may ask you to confirm with `yes`.

After deployment, inspect the generated values:

```bash
terraform output
terraform output -raw bucket_name
terraform output -raw bucket_console_url
```

To remove the bucket and uploaded objects:

```bash
terraform destroy
```

> [!WARNING]
> The bucket must be empty before AWS can delete it. Confirm that the destroy plan only includes resources you intend to remove.

## Notes

- `terraform.tfstate` contains infrastructure state and may contain sensitive information. Protect it and do not publish it in a public repository.
- For repeated or team use, store state in a remote backend such as an S3 backend with DynamoDB locking or an equivalent Terraform backend.
- The public access block is enabled by default, but it does not replace an explicit review of bucket policies and IAM permissions.
