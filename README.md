# AWS Architecture with Terraform

**Author: Rafael Rodríguez**

This repository documents my learning journey building AWS architectures using Terraform. Each project is a small, focused infrastructure exercise that combines infrastructure-as-code concepts with AWS services, with the goal of progressing from basic resource creation to complete architectures.

Don't expect a very refine and precise architecture projects. Those projects were done while I was learnign, so they may not be the ebst one. Even though, you can use them and make them better.

## Projects

| Project | AWS resources | Key concepts | Status |
|---|---|---|---|
| [p1_s3_bucket](p1_s3_bucket/) | Amazon S3 bucket and public access block | Terraform resources, variables, outputs, file uploads, bucket security | Complete |

## Project index

### [p1_s3_bucket](p1_s3_bucket/)

Creates a private Amazon S3 bucket and uploads every file found in the local `uploads/` directory.

- Configures the AWS Region and bucket name with Terraform variables.
- Blocks public ACLs and policies.
- Preserves relative file paths as S3 object keys.
- Detects file changes using MD5 ETags.
- Outputs the bucket name, Region, uploaded keys, and AWS Console URL.

See the [project README](p1_s3_bucket/README.md) for prerequisites and local execution instructions.

## Repository structure

```text
AWS_projects/
├── p1_s3_bucket/  # Private S3 bucket and local file uploads
└── README.md      # Repository overview and project index
```

## Common requirements

The projects use Terraform and AWS credentials stored locally or through AWS CLI profiles. Individual projects may require additional tools or AWS permissions, which are documented in their own README files.

General requirements:

- Terraform 1.x
- AWS CLI 2.x
- An AWS account
- AWS IAM permissions appropriate for the resources being created

## Security

Do not commit AWS access keys, secrets, Terraform variable files containing sensitive values, or Terraform state files. This repository's [`.gitignore`](.gitignore) excludes credentials, `*.tfvars` files, state files, and local Terraform cache files.

## Workflow

A typical project workflow is:

```bash
cd p1_s3_bucket
terraform init
terraform validate
terraform plan
terraform apply
```

Always review the execution plan before applying it. Use `terraform destroy` when you want to remove the resources created by a project.
