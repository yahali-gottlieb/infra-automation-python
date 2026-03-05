# Infrastructure Provisioning Simulator

## Overview
This project is an automated Infrastructure-as-Code (IaC) simulator designed to model the provisioning and configuration of virtual environments. It uses an Object-Oriented Python application to generate, validate, and store AWS EC2-style machine configurations, while simultaneously triggering Bash scripts to automate local service deployment. 

This serves as the foundational skeleton for a broader infrastructure automation tool, with future phases intended to integrate directly with AWS and Terraform.

## Core Features
* **Object-Oriented Design:** Encapsulates machine properties, logic, and AWS instance type mapping within a dedicated Python class.
* **Strict Input Validation:** Utilizes `pydantic` to ensure hardware requirements and OS inputs are strictly validated before any state changes occur.
* **State Management:** Maintains a simulated AWS environment state by appending standard EC2 JSON structures to `configs/instances.json`.
* **Automated Provisioning:** Dynamically executes Bash scripts via Python's `subprocess` module to configure services (e.g., Nginx) on the host machine.
* **Unified Logging:** Captures both Python system events and Bash standard output/errors into a centralized `logs/provisioning.log` file for easier debugging.

## Project Structure
` ` `text
infra-automation/
├── configs/
│   └── instances.json          # Simulated AWS infrastructure state
├── logs/
│   └── provisioning.log        # Unified application and execution logs
├── scripts/
│   └── install_service.sh      # Bash automation for package installation
├── src/
│   ├── machine.py              # Core Machine class and state logic
│   └── infra_simulator.py      # Main CLI execution and validation logic
├── .gitignore
└── README.md
` ` `

## Setup Instructions

### Prerequisites
* Python 3.7+
* A Linux environment (or WSL on Windows) to execute the Bash provisioning scripts.

### Installation
1. **Clone the repository:**
   ` ` `bash
   git clone <repository-url>
   cd infra-automation
   ` ` `

2. **Set up a Python virtual environment:**
   ` ` `bash
   python3 -m venv .venv
   source .venv/bin/activate
   ` ` `

3. **Install dependencies:**
   ` ` `bash
   pip install pydantic
   ` ` `

4. **Make the script executable:**
   ` ` `bash
   chmod +x scripts/install_service.sh
   ` ` `

## Usage
The application operates via a Command Line Interface (CLI).

**1. Create a machine state without provisioning:**
` ` `bash
python src/infra_simulator.py --name web-server --os Ubuntu --cpu 2 --ram 4
` ` `

**2. Create a machine state AND trigger the provisioning script:**
` ` `bash
python src/infra_simulator.py --name db-server --os Ubuntu --cpu 4 --ram 8 --provision
` ` `

**3. Run standalone provisioning only:**
` ` `bash
python src/infra_simulator.py --provision
` ` `

## Example Output

**Successful Execution:**
` ` `text
$ python src/infra_simulator.py --name web-01 --os Ubuntu --cpu 2 --ram 4 --provision
Machine 'web-01' deployed successfully to JSON!
Running provisioning script for web-01...
Provisioning complete! Check logs/provisioning.log for detailed output.
` ` `

**Validation Error Handling:**
` ` `text
$ python src/infra_simulator.py --name db-01 --os Ubuntu --cpu 2 --ram sixtyfour
Validation Error! Check your inputs:
  - Argument '--ram': Input should be a valid integer, unable to parse string as an integer (Input provided: 'sixtyfour')
` ` `

## Future Roadmap
* [ ] Replace local mock provisioning with the `boto3` SDK for real AWS EC2 instance creation.
* [ ] Introduce Terraform modules to handle security groups and VPC configurations.
* [ ] Expand Bash scripts to handle multi-node configurations and database setups.