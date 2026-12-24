# DevOps Ready Project 🚀

An end-to-end **DevOps interview & career preparation web application** designed to help candidates get job-ready for DevOps roles. This project also serves as a real-world showcase of modern cloud-native engineering, featuring containerized deployment on **AWS ECS**, **Amazon ECR**, modular **Terraform** infrastructure, automated **Trivy** security scanning, and **GitHub Actions** CI/CD pipelines.

---

## 🏗 Architecture & Tech Stack

- **Application:** Python Web App (`src/`) running on port `8000`
- **Containerization:** Docker (Multi-stage / Production-ready `Dockerfile` at root)
- **Container Registry:** Amazon ECR
- **Compute / Orchestration:** AWS ECS
- **Infrastructure as Code (IaC):** Terraform (`terraform/` — modular AWS architecture including VPC, ECS, ECR, IAM OIDC, and Monitoring)
- **State Management:** S3 Remote Backend with State Locking
- **CI/CD:** GitHub Actions (`.github/workflows/`)
- **Security & Auth:**
  - **GitHub OIDC** for keyless authentication to AWS
  - **Trivy** vulnerability scanning integrated into the pipeline (with `.trivyignore`)
- **Versioning:** Automated image tagging controlled via the `VERSION` file
- **Testing:** Automated test suite in `tests/`

---

## 📁 Project Structure

```text
devops-ready-project/
├── .github/
│   └── workflows/       # GitHub Actions CI/CD pipelines (test, scan, build, deploy)
├── src/                 # Python web application source code (runs on port 8000)
├── terraform/           # Modular Terraform IaC (networking, ECS, ECR, OIDC, monitoring)
├── tests/               # Automated unit & integration tests
├── .gitignore           # Ignored local, Python, and Terraform files
├── .trivyignore         # Trivy vulnerability scan exemptions
├── Dockerfile           # Docker image definition
├── README.md            # Project documentation
├── VERSION              # Version file for automated Docker image tagging
└── requirements.txt     # Python dependencies
```

---

## 🔄 CI/CD Pipeline

The automated **GitHub Actions** workflows handle the full lifecycle from code push to deployment:
1. **Testing:** Runs automated tests from the `tests/` directory.
2. **Versioning & Build:** Reads the version from `VERSION` and builds the Docker image.
3. **Security Scanning:** Scans the container image for vulnerabilities using **Trivy** (respecting rules in `.trivyignore`).
4. **Push to ECR:** Authenticates to AWS securely via **GitHub OIDC** (no long-lived AWS keys) and pushes the tagged image to **Amazon ECR**.
5. **Deploy to ECS:** Updates and deploys the new image revision to the **AWS ECS** service.

---

## 🚀 Getting Started

### Prerequisites
- [Docker](https://www.docker.com/)
- [Python 3.x](https://www.python.org/)
- [Terraform](https://www.terraform.io/) >= 1.5
- [AWS CLI](https://aws.amazon.com/cli/) configured (for infrastructure management)

### Run Locally with Docker
```bash
# Clone the repository
git clone https://github.com/nitzanvm-dev/devops-ready-project.git
cd devops-ready-project

# Build the Docker image
docker build -t devops-ready-app .

# Run the container (exposed on port 8000)
docker run -p 8000:8000 devops-ready-app
```
Then open your browser at `http://localhost:8000`.

### Run Locally with Python
```bash
# Install dependencies
pip install -r requirements.txt

# Run tests
pytest tests/

# Start the application (check src/ for your entrypoint if different)
python src/app.py
```

### Provision AWS Infrastructure (Terraform)
```bash
cd terraform

# Initialize the remote backend and providers
terraform init

# Review the execution plan
terraform plan

# Apply the infrastructure changes
terraform apply
```

---

## 🔐 Security Highlights
- **Keyless CI/CD:** Uses **GitHub OIDC** to assume AWS IAM roles dynamically without storing static credentials in GitHub Secrets.
- **Container Security:** Automated **Trivy** scanning catches known CVEs before images are promoted.
- **Safe Team Collaboration:** Terraform state is managed remotely in S3 with locking enabled.

---

## 👥 Contributors
- **Nitzan Ben Ezra** – [@nitzan-dev](https://github.com/nitzan-dev)
- **Asaf Dego** - [@asafdego](https://github.com/asafdego)
