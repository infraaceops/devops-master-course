# Lab 2: Terraform Exercises

## Exercise 1: Setting Up Terraform

1. **Objective**: Install Terraform on your local machine.
2. **Instructions**:
   - Download the latest version of Terraform from the [official website](https://www.terraform.io/downloads.html).
   - Follow the installation instructions for your operating system.
   - Verify the installation by running `terraform -version` in your terminal.

## Exercise 2: Creating Your First Terraform Configuration

1. **Objective**: Write a simple Terraform configuration to provision an AWS EC2 instance.
2. **Instructions**:
   - Create a new directory for your Terraform project.
   - Inside the directory, create a file named `main.tf`.
   - Add the following configuration to `main.tf`:
     ```hcl
     provider "aws" {
       region = "us-east-1"
     }

     resource "aws_instance" "example" {
       ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID
       instance_type = "t2.micro"
     }
     ```
   - Initialize your Terraform project by running `terraform init`.
   - Validate your configuration with `terraform validate`.

## Exercise 3: Applying Your Configuration

1. **Objective**: Apply your Terraform configuration to create the EC2 instance.
2. **Instructions**:
   - Run `terraform apply` and review the proposed changes.
   - Type `yes` to confirm and create the resources.
   - Once the process is complete, log in to your AWS console to verify the EC2 instance is running.

## Exercise 4: Modifying Your Configuration

1. **Objective**: Modify your Terraform configuration to change the instance type.
2. **Instructions**:
   - Update the `instance_type` in your `main.tf` file to `t2.small`.
   - Run `terraform apply` again and confirm the changes.
   - Verify the changes in the AWS console.

## Exercise 5: Destroying Resources

1. **Objective**: Clean up your resources to avoid incurring charges.
2. **Instructions**:
   - Run `terraform destroy` to remove the EC2 instance.
   - Confirm the action by typing `yes`.

## Conclusion

- Review the exercises completed in this lab.
- Ensure you understand the basic commands and workflow of Terraform.
- Prepare for the next lab by exploring additional Terraform features and resources.