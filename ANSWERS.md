### 1\. The platform team wants to enforce that no EC2 instance can be deployed using an AMI older than 30 days. Where in the Terraform workflow would you implement this check, and what tooling would you use?

I would add a check during the Terraform plan stage to verify the AMI creation date. Using tools like OPA or Sentinel, I would block the deployment if the AMI is older than 30 days.

### 2\. A developer on an application team tells you they've hardcoded an AMI ID directly into their Terraform module instead of referencing the platform team's approved channel. What's the risk, and how would you address it both technically and through process?

Hardcoding an AMI ID can create security risks because developers might use outdated or unapproved images. I would ask them to use the platform team's approved AMI through SSM Parameter Store and enforce this using CI/CD policy checks. I would also make AMI approval mandatory during code reviews.

### 3\. You are asked to design a CI/CD pipeline step that automatically triggers a terraform apply when a new AMI version is promoted to the production channel. What are the risks of full automation here, and what guardrails would you put in place?

If we automatically apply every new AMI, an untested image could reach production and cause downtime. To avoid this, I would first validate the AMI, run security checks, and deploy it in staging. Before production deployment, I would include a manual approval step, Terraform plan review, monitoring, and rollback options.