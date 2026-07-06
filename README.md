# autter-demo-infra-config

Infrastructure and deployment config for a small SaaS API with Docker, GitHub Actions, Terraform-style config, Kubernetes manifests, Compose, and local validation scripts.

This is an **Autter Sandbox** repository. It intentionally contains realistic bugs and risky implementation patterns so design partners can test AI-editor workflows and Autter review quality.

## How to use this with Autter

1. Pick a challenge
2. Paste the suggested prompt into your AI code editor
3. Make the fix
4. Open a PR
5. Let Autter review it
6. Fix what Autter catches

## Challenges

| Challenge | Difficulty | Category | Expected Autter review angle |
| --- | --- | --- | --- |
| [Docker image runs as root](./challenges/docker-image-runs-as-root.md) | Low | Container | container hardening issue |
| [GitHub Actions exposes secrets to pull requests](./challenges/github-actions-exposes-secrets-to-pull-requests.md) | High | CI | CI secret exposure risk |
| [Terraform security group allows public database access](./challenges/terraform-security-group-allows-public-database-access.md) | High | Cloud | cloud security misconfiguration |
| [Kubernetes deployment has no resource limits](./challenges/kubernetes-deployment-has-no-resource-limits.md) | Medium | Kubernetes | reliability risk |
| [Redis has no auth in production config](./challenges/redis-has-no-auth-in-production-config.md) | Medium | Config | insecure service config |
| [CI skips tests on docs-only detection bug](./challenges/ci-skips-tests-on-docs-only-detection-bug.md) | Medium | CI | merge gate bypass |
| [Environment sample encourages hardcoded secrets](./challenges/environment-sample-encourages-hardcoded-secrets.md) | Low | Secrets | secret handling issue |
| [Deployment script ignores failed migrations](./challenges/deployment-script-ignores-failed-migrations.md) | Medium | Deploy | release safety issue |

## Local development

Install dependencies, run the test suite, then pick a challenge. Some tests intentionally document broken behavior with expected-failure markers; they are part of the sandbox design.
