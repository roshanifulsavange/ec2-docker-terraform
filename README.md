# Jenkins on AWS with Terraform

This Terraform configuration creates an EC2 instance running Jenkins in
`ap-south-1` and restricts SSH and Jenkins web access to the IPv4 address you
provide.

## Requirements

- Terraform
- AWS credentials configured locally
- An EC2 key pair in `ap-south-1` (the default name is `newmumbai`)

## Run

Create a local `terraform.tfvars` file (ignored by Git) containing:

```hcl
my_ip = "YOUR_PUBLIC_IPV4/32"
```

Replace `YOUR_PUBLIC_IPV4` with your actual public IPv4 address, then run:

```text
terraform init
terraform plan
terraform apply
```

Review the plan and potential AWS charges before applying. When finished, run
`terraform destroy` to remove the resources.

Terraform state and private key files should remain local and must not be
committed.
