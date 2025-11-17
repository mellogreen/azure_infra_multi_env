# Terraform Azure Infrastructure Project

This project provides a modular and reusable framework for deploying Azure cloud infrastructure using Terraform. It is designed to allow for easy management of resources through parent and child modules.

## Project Structure

- **main.tf**: Entry point for the Terraform configuration, defining resources and modules.
- **variables.tf**: Input variables for parameterizing the infrastructure.
- **outputs.tf**: Output values to extract information about created resources.
- **providers.tf**: Specifies the required providers and their configurations.
- **terraform.tfvars**: Contains values for the variables declared in `variables.tf`.

### Modules

- **modules/networking**: Contains resources related to networking.
  - **main.tf**: Defines networking resources such as virtual networks and subnets.
  - **variables.tf**: Input variables specific to the networking module.
  - **outputs.tf**: Output values for the networking module.

- **modules/compute**: Contains resources related to compute.
  - **main.tf**: Defines compute resources such as virtual machines.
  - **variables.tf**: Input variables specific to the compute module.
  - **outputs.tf**: Output values for the compute module.

- **modules/storage**: Contains resources related to storage.
  - **main.tf**: Defines storage resources such as storage accounts and containers.
  - **variables.tf**: Input variables specific to the storage module.
  - **outputs.tf**: Output values for the storage module.

### Environments

- **environments/dev**: Configuration for the development environment.
  - **main.tf**: Resources and modules for the development environment.
  - **variables.tf**: Input variables specific to the development environment.
  - **terraform.tfvars**: Values for the variables specific to the development environment.

- **environments/prod**: Configuration for the production environment.
  - **main.tf**: Resources and modules for the production environment.
  - **variables.tf**: Input variables specific to the production environment.
  - **terraform.tfvars**: Values for the variables specific to the production environment.

## Getting Started

1. **Clone the repository**: 
   ```bash
   git clone <repository-url>
   cd terraform-azure-infrastructure
   ```

2. **Configure your Azure credentials**: Ensure you have the necessary permissions and credentials to deploy resources in Azure.

3. **Initialize Terraform**: 
   ```bash
   terraform init
   ```

4. **Plan the deployment**: 
   ```bash
   terraform plan
   ```

5. **Apply the configuration**: 
   ```bash
   terraform apply
   ```

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for details.