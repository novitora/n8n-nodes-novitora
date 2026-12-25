#!/usr/bin/env bash
# Stop a release whose environment is missing or lets in more than its own release tags.
#
# Usage: GH_TOKEN=... GITHUB_REPOSITORY=owner/name scripts/check-environment.sh <environment>
#
# GitHub makes a missing environment by itself when a job names it, without any rule. So the job before the
# release looks first: the environment has to exist and admit the tags v*.*.*, and nothing else.
set -euo pipefail

environment="${1:?usage: check-environment.sh <environment>}"
repository="${GITHUB_REPOSITORY:?set GITHUB_REPOSITORY}"

chosen_refs_only="$(gh api "repos/$repository/environments/$environment" --jq '.deployment_branch_policy.custom_branch_policies == true')" || {
  echo "error: the environment $environment does not exist yet; a maintainer has to make it before the first release" >&2
  exit 1
}
[[ "$chosen_refs_only" == true ]] || {
  echo "error: any branch may use the environment $environment; it has to admit only the tags v*.*.*" >&2
  exit 1
}
admitted="$(gh api "repos/$repository/environments/$environment/deployment-branch-policies" --jq '[.branch_policies[] | "\(.type) \(.name)"] | join(", ")')"
[[ "$admitted" == "tag v*.*.*" ]] || {
  echo "error: the environment $environment admits \"$admitted\"; it has to admit only the tags v*.*.*" >&2
  exit 1
}
echo "the environment $environment exists and admits only the tags v*.*.*"
