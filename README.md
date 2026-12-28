CloudScale - Final Project
Aishaa Hassan and Saja Salah
Node.js web app deployed to AKS using Docker, Terraform and GitHub Actions.
- app/ : web app and Dockerfile
- terraform/ : Resource Group, ACR, AKS
- k8s/ : Deployment and LoadBalancer Service
- .github/workflows/ci-cd.yml : CI/CD with manual approval
Run locally: docker build -t cloudscale ./app then docker run -p 8080:3000 cloudscale
Cleanup: terraform destroy
