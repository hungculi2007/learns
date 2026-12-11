# AZ-400 Learning Path
[![Create Issue using GitHub App](https://github.com/hungculi2007/learns/actions/workflows/create-issue.yml/badge.svg)](https://github.com/hungculi2007/learns/actions/workflows/create-issue.yml)
This repository provides a practical learning path for the **Microsoft Certified: DevOps Engineer Expert** certification, earned by passing the [AZ-400 exam](https://learn.microsoft.com/credentials/certifications/exams/az-400/).

## Prerequisites

AZ-400 validates DevOps engineering skills, including designing and implementing continuous integration and delivery pipelines. Before starting, use one of these as a foundation:

- [Azure Administrator (AZ-104)](https://learn.microsoft.com/credentials/certifications/exams/az-104/)
- [Azure Developer (AZ-204)](https://learn.microsoft.com/credentials/certifications/exams/az-204/)

Candidates should already be comfortable with Azure fundamentals, Git, Azure DevOps or GitHub Actions, and basic scripting.

## Certification roadmap

| Stage | Goal | Suggested duration |
| --- | --- | --- |
| 1. Foundations | Refresh Git, Azure, and DevOps concepts | 1 week |
| 2. Planning and collaboration | Design work tracking, source control, and review processes | 1 week |
| 3. Continuous integration | Automate builds and testing | 2 weeks |
| 4. Continuous delivery | Deploy applications and infrastructure safely | 2 weeks |
| 5. Security and compliance | Add identity, secrets, dependency, and policy controls | 1 week |
| 6. Feedback and operations | Instrument applications and improve reliability | 1 week |
| 7. Exam preparation | Complete practice tests and timed revision | 1-2 weeks |

Adjust this schedule to suit your available time. Hands-on practice is more important than only watching videos or reading documentation.

## Repository structure

Hands-on exercises are organized under [`labs/`](./labs/). Each lab folder contains a README with its goals, activities, and suggested evidence to save. Start with the [labs index](./labs/README.md), then work through the folders in order. Add reusable CI/CD definitions to [`pipelines/`](./pipelines/).

```text
.
├── README.md
├── labs/
│   ├── README.md
│   ├── 01-devops-fundamentals/
│   ├── 02-planning-and-source-control/
│   ├── 03-continuous-integration/
│   ├── 04-continuous-delivery/
│   ├── 05-infrastructure-as-code/
│   ├── 06-security-and-compliance/
│   ├── 07-monitoring-and-feedback/
│   ├── 08-capstone/
│   └── 09-exam-preparation/
└── pipelines/
    └── README.md
```

## 1. DevOps fundamentals

Learn the purpose and principles of DevOps, including:

- Continuous integration and continuous delivery
- Shared responsibility and collaboration
- Infrastructure as code
- Configuration management
- Service-level indicators and objectives
- Blameless incident response
- Azure DevOps and GitHub Actions terminology

Review:

- [Azure DevOps documentation](https://learn.microsoft.com/azure/devops/)
- [GitHub Actions documentation](https://docs.github.com/actions)
- [Microsoft Cloud Adoption Framework: DevOps](https://learn.microsoft.com/azure/cloud-adoption-framework/strategy/define-devops)

## 2. Planning and source control

Study:

- Azure Boards work items, iterations, and queries
- Git branching strategies
- Pull requests and protected branches
- Git history, tags, merges, and rebasing
- Fork workflows and cross-team collaboration
- Migration from TFVC or another repository
- Package feeds and artifact versioning

Build hands-on:

1. Create an Azure DevOps project or GitHub repository.
2. Define an Epic, Feature, User Story, and tasks.
3. Configure a protected branch.
4. Create a feature branch and submit a pull request.
5. Review, approve, and merge the change.

## 3. Continuous integration

Study:

- Build agents and hosted agents
- YAML pipelines and classic pipelines
- Pipeline stages, jobs, and tasks
- Variable groups and pipeline variables
- Secure files and service connections
- Unit, integration, and code coverage tests
- Build, dependency, container, and test reporting
- Pipeline caching and parallelism

Build hands-on:

1. Create a pipeline that runs on pull requests.
2. Restore dependencies and run tests.
3. Publish test results and code coverage.
4. Build and push a container image.
5. Publish versioned build artifacts.

Use Microsoft Learn modules for [Azure Pipelines](https://learn.microsoft.com/azure/devops/pipelines/) and [GitHub Actions](https://learn.microsoft.com/training/modules/introduction-to-github-actions/).

## 4. Continuous delivery

Study:

- Environments and approvals
- Deployment gates and checks
- Blue-green and canary releases
- Feature flags
- Rollbacks and release strategies
- Kubernetes deployments
- Azure App Service and Azure Container Apps deployments
- Release variables and secrets

Build hands-on:

1. Deploy the same application to Development and Production.
2. Add a manual approval before Production.
3. Use a separate service connection for each environment.
4. Configure a health check or deployment gate.
5. Practice both successful deployment and rollback.

## 5. Infrastructure as code

Study:

- Azure Resource Manager templates
- Bicep
- Terraform fundamentals
- Idempotency and desired-state configuration
- State management and secret handling
- Resource compliance and naming policies
- Configuration drift detection
- Reusable modules and deployment strategies

Build hands-on:

1. Author a Bicep or Terraform module.
2. Deploy resources through a pipeline.
3. Preview changes before applying them.
4. Add policy or validation checks.
5. Re-run the pipeline to verify idempotency.

Useful resources:

- [Bicep documentation](https://learn.microsoft.com/azure/azure-resource-manager/bicep/)
- [Azure Policy documentation](https://learn.microsoft.com/azure/governance/policy/)
- [Terraform on Azure](https://learn.microsoft.com/azure/developer/terraform/)

## 6. Security and compliance

Study:

- Microsoft Entra identities and managed identities
- Role-based access control
- Azure Key Vault
- Pipeline secret handling
- Supply-chain and dependency scanning
- Container vulnerability scanning
- Code scanning and secret scanning
- Microsoft Defender for Cloud
- Audit logs and compliance reporting

Build hands-on:

1. Replace stored credentials with a managed identity.
2. Store application secrets in Azure Key Vault.
3. Add dependency and container scanning to a pipeline.
4. Apply the principle of least privilege.
5. Review failures and remediation steps.

## 7. Monitoring and continuous feedback

Study:

- Azure Monitor
- Application Insights
- Azure Log Analytics
- Distributed tracing and telemetry
- Dashboards and alerts
- Availability tests
- Service health and incident management
- Feedback loops and value-stream metrics

Build hands-on:

1. Instrument a web application.
2. Create a dashboard for latency, errors, traffic, and saturation.
3. Configure an alert for a meaningful threshold.
4. Trace a request across application dependencies.
5. Add the alert or incident data to a backlog.

## 8. Recommended hands-on project

Create an end-to-end project that includes:

- A Git repository with protected branches and pull requests
- Automated build and test stages
- Dependency, secret, and container scanning
- Bicep or Terraform infrastructure
- Development and Production environments
- Manual approval for Production
- Blue-green or canary deployment capability
- Application Insights telemetry
- Dashboards and alerts
- Automated rollback documentation

## Exam preparation

Before the exam:

1. Review the current [AZ-400 exam study guide](https://learn.microsoft.com/credentials/certifications/resources/study-guides/az-400).
2. Check the skills outline for recently changed topics.
3. Complete a practice exam under timed conditions.
4. Review every explanation, especially incorrect answers.
5. Repeat hands-on labs for areas that are not confident.
6. Schedule the exam only after consistently passing practice tests.

The exam skills and question distribution can change. Treat the current Microsoft study guide as the source of truth.

## Useful official links

- [AZ-400 exam page](https://learn.microsoft.com/credentials/certifications/exams/az-400/)
- [AZ-400 learning collection](https://learn.microsoft.com/training/)
- [Azure DevOps learning documentation](https://learn.microsoft.com/azure/devops/)
- [Microsoft Learn for GitHub](https://learn.microsoft.com/training/github/)
- [Microsoft Applied Skills and certifications](https://learn.microsoft.com/credentials/)
