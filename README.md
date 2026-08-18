# autter-demo-infra-config

A realistic broken infrastructure/configuration repo for testing [Autter](https://autter.dev) code review workflows on deployment and CI changes.

This repository is part of the Autter Sandbox set. It models infrastructure for a small SaaS API with Docker, GitHub Actions, Terraform-style config, Kubernetes manifests, Docker Compose, environment examples, and deployment scripts. The code intentionally includes cloud, container, CI, Kubernetes, Redis, secrets, and release-safety issues.

## What this repo includes

- Dockerfile for a sample Node.js API service
- Docker Compose with API, worker, Postgres, and Redis
- GitHub Actions CI workflow
- Terraform-style security group config
- Kubernetes deployment manifest
- Environment variable example file
- Local validation script
- Challenge files with copy-paste AI editor prompts
- GitHub issue templates copied from the challenge files

## Quick start

```bash
git clone https://github.com/Autter-dev/autter-demo-infra-config.git
cd autter-demo-infra-config
npm install
npm test
```

Optional local container run:

```bash
docker compose up --build
```

The validation script checks that the expected sandbox files exist. It does not require real cloud credentials.

## Demo flow with Autter

1. Fork this repository or create a working branch.
2. Go to [autter.dev](https://autter.dev) and sign in.
3. Connect GitHub to Autter if it is not connected already.
4. Add this repository to the Autter installation or select it from the Autter dashboard.
5. Pick one challenge from the table below.
6. Open the matching file in `/challenges`.
7. Copy the "Suggested AI Editor Prompt" into Cursor, Claude Code, Copilot, Windsurf, or another AI code editor.
8. Let the editor implement a small fix and add or update validation where useful.
9. Push the branch and open a pull request.
10. Let Autter review the PR, then address the findings it raises.

Good first demos are "GitHub Actions exposes secrets to pull requests" and "Terraform security group allows public database access" because they show Autter reviewing high-impact infrastructure changes without needing real cloud access.

## How the sandbox is designed

This repo is intentionally imperfect. Do not fix every issue on `main`. Each challenge is meant to create one focused PR.

Most validation is static and local by design. The goal is to make infrastructure PRs easy to open and review in Autter without provisioning real resources.

## Challenges

| Challenge                                                                                                                        | Difficulty | Category   | Expected Autter review angle    |
| -------------------------------------------------------------------------------------------------------------------------------- | ---------- | ---------- | ------------------------------- |
| [Docker image runs as root](./challenges/docker-image-runs-as-root.md)                                                           | Low        | Container  | container hardening issue       |
| [GitHub Actions exposes secrets to pull requests](./challenges/github-actions-exposes-secrets-to-pull-requests.md)               | High       | CI         | CI secret exposure risk         |
| [Terraform security group allows public database access](./challenges/terraform-security-group-allows-public-database-access.md) | High       | Cloud      | cloud security misconfiguration |
| [Kubernetes deployment has no resource limits](./challenges/kubernetes-deployment-has-no-resource-limits.md)                     | Medium     | Kubernetes | reliability risk                |
| [Redis has no auth in production config](./challenges/redis-has-no-auth-in-production-config.md)                                 | Medium     | Config     | insecure service config         |
| [CI skips tests on docs-only detection bug](./challenges/ci-skips-tests-on-docs-only-detection-bug.md)                           | Medium     | CI         | merge gate bypass               |
| [Environment sample encourages hardcoded secrets](./challenges/environment-sample-encourages-hardcoded-secrets.md)               | Low        | Secrets    | secret handling issue           |
| [Deployment script ignores failed migrations](./challenges/deployment-script-ignores-failed-migrations.md)                       | Medium     | Deploy     | release safety issue            |

## Recommended PR description

```markdown
## What changed

- Fixed the selected challenge
- Added or updated validation where useful

## Why

- The previous implementation allowed the broken behavior described in `/challenges/...`

## Validation

- npm test
- Any relevant local static checks

## Risks

- Note any behavior that Autter should review carefully
```

## Learn more

Visit [autter.dev](https://autter.dev) to learn more about Autter and connect this repository as a review demo.
