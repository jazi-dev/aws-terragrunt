# Session 8: Terragrunt Application Foundation

## Goal

This project introduces Terragrunt after the Terraform fundamentals from
Session 6 and reusable Terraform modules from Session 7.

One composition module connects three focused resource modules and creates an
application foundation in three environments:

- Development
- Staging
- Production

Each environment receives:

- A private, encrypted, versioned S3 bucket for non-sensitive configuration
- A Secrets Manager secret container for sensitive configuration
- An encrypted ECR repository with image scanning and lifecycle cleanup

Terragrunt removes repeated provider and backend configuration while supplying
different inputs to the same Terraform module.

## Project Structure

```text
Phase2_Session8/
├── modules/
│   ├── app-foundation/
│   │   ├── main.tf
│   │   ├── moved.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── versions.tf
│   ├── s3/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── versions.tf
│   ├── secrets-manager/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── versions.tf
│   └── ecr/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── versions.tf
├── live/
│   ├── root.hcl
│   ├── dev/
│   │   └── terragrunt.hcl
│   ├── staging/
│   │   └── terragrunt.hcl
│   └── prod/
│       └── terragrunt.hcl
├── build-all.sh
├── destroy-all.sh
├── .gitignore
└── README.md
```

## Terraform and Terragrunt Responsibilities

Terraform defines what AWS resources to create:

- `modules/s3` contains only S3 resources.
- `modules/secrets-manager` contains only Secrets Manager resources.
- `modules/ecr` contains only ECR resources.
- `modules/app-foundation` is a composition module. It contains no AWS
  resources and connects the three focused child modules.

The S3 configuration object needs the secret ARN, so `app-foundation` passes
the Secrets Manager module output into the S3 module input. Terraform uses
this reference to create the dependency automatically.

`modules/app-foundation/moved.tf` maps the original resource addresses to the
new child-module addresses. If an environment was already applied, Terraform
can update its state without destroying and recreating those resources.

Terragrunt defines how and where the module runs:

- `live/root.hcl` generates the AWS provider.
- `live/root.hcl` configures and bootstraps the shared S3 state backend.
- Each environment's `terragrunt.hcl` selects the module and supplies inputs.
- `path_relative_to_include()` gives every environment a separate state key.

The resulting state layout is:

```text
education-session8-tfstate-ACCOUNT_ID
├── dev/terraform.tfstate
├── staging/terraform.tfstate
└── prod/terraform.tfstate
```

The backend uses encryption and native S3 lock files. Terragrunt creates the
backend bucket when the first command is run with `--backend-bootstrap`.

## Environment Differences

Development uses mutable ECR image tags and keeps five tagged images. Staging
and production use immutable tags and keep ten and twenty images respectively.

For repeatable classroom cleanup, all environments:

- Allow Terraform to empty the configuration bucket during destroy.
- Allow Terraform to remove an ECR repository containing images.
- Delete Secrets Manager secrets immediately during destroy.

Immediate secret deletion and force deletion are useful for a course but should
be reconsidered for production systems.

## Prerequisites

- Terraform 1.10 or newer
- Terragrunt
- AWS CLI
- AWS credentials that can manage S3, Secrets Manager, and ECR

Verify the installed tools and active AWS identity:

```bash
terraform version
terragrunt --version
aws sts get-caller-identity
```

## Format and Validate

From `Phase2_Session8`, run:

```bash
terraform fmt -recursive
terragrunt hcl format
terragrunt hcl validate
```

## Plan One Environment

Development:

```bash
cd live/dev
terragrunt run --backend-bootstrap -- plan
```

Terragrunt copies the Terraform module into its cache, generates `provider.tf`
and `backend.tf`, initializes Terraform, and displays the plan.

## Apply One Environment

```bash
cd live/dev
terragrunt run --backend-bootstrap -- apply
```

Review the plan before entering `yes`. AWS resources can create charges.

## Plan or Apply All Environments

From the project directory:

```bash
terragrunt run --all --working-dir live --backend-bootstrap -- plan
bash build-all.sh
```

`build-all.sh` applies all three environments. It disables automatic approval
so each Terraform apply still requires confirmation.

## Add a Secret Value Safely

Terraform creates only the Secrets Manager container. It intentionally does not
manage the secret value because Terraform would store that value in state.

After applying Development, obtain the secret ARN:

```bash
SECRET_ARN="$(terragrunt --working-dir live/dev output -raw secret_arn)"
```

Read a value without displaying it or placing it in shell history, then send it
to Secrets Manager:

```bash
read -s SECRET_VALUE
aws secretsmanager put-secret-value \
  --secret-id "$SECRET_ARN" \
  --secret-string "$SECRET_VALUE"
unset SECRET_VALUE
```

## Inspect the Outputs

For Development:

```bash
terragrunt --working-dir live/dev output
```

The outputs include:

- Configuration bucket name
- Sample configuration object key
- Secret ARN
- ECR repository name and URL

## Push an Image to ECR

Get the Development repository URL and authenticate Docker:

```bash
ECR_URL="$(terragrunt --working-dir live/dev output -raw ecr_repository_url)"
aws ecr get-login-password --region us-east-1 \
  | docker login --username AWS --password-stdin "${ECR_URL%%/*}"
```

Tag and push an existing local image:

```bash
docker tag my-app:latest "$ECR_URL:v1"
docker push "$ECR_URL:v1"
```

Development allows a tag such as `v1` to be replaced. Staging and production
reject replacement because their ECR tags are immutable.

## Destroy Resources

Destroy one environment:

```bash
terragrunt --working-dir live/dev destroy
```

Destroy all environments:

```bash
bash destroy-all.sh
```

The shared backend bucket is intentionally retained because it is not managed
by the application module. After destroying every environment and confirming
that its state is no longer needed, it can be removed manually:

```bash
ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
aws s3 rb "s3://education-session8-tfstate-${ACCOUNT_ID}" --force
```

## Cost and Security Notes

- Secrets Manager charges per secret and for API calls.
- S3 charges for stored objects and requests.
- ECR charges for stored image data.
- The configuration buckets block all public access.
- ECR repositories enable encryption and image scanning.
- Never commit secret values, `.tfvars` files, state files, or Terragrunt cache
  directories.

## Key Lesson

Small Terraform modules keep each AWS service focused and reusable. The
composition module connects them into one application foundation. Terragrunt
keeps environment configuration, provider generation, remote state, and
multi-environment commands consistent and DRY.
# aws-terragrunt
# aws-terragrunt
