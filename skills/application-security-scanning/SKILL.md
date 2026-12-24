---
name: application-security-scanning
description: Set up and triage SAST, DAST, SCA, IaC, container, and secrets scanning in CI/CD. Use when integrating Semgrep, CodeQL, Snyk, Checkov, Trivy, OWASP ZAP, or similar scanners, defining security quality gates, handling false positives, or producing scan evidence for audits.
---

# Application Security Scanning

Scanning is a set of distinct controls, not one tool. Each scanner class finds a different failure. Running one and calling it security coverage is how critical findings ship.

## Scanner classes

- SAST analyzes source code: Semgrep or CodeQL. Catches injection, unsafe deserialization, and dangerous API use before merge.
- SCA analyzes dependencies: Snyk, Dependabot, or Trivy. Catches known CVEs and license risk in third-party packages. Pin versions and generate an SBOM.
- IaC scanning analyzes Terraform, Kubernetes, and CloudFormation: Checkov or tfsec. Catches public storage, open security groups, and unencrypted resources before apply.
- Container scanning analyzes images: Trivy or the registry scanner. Scan at build, gate promotion on findings, and rescan running images as new CVEs publish.
- Secrets scanning analyzes history and diffs: gitleaks or trufflehog. A committed secret is compromised even after deletion. Rotate first, clean history second.
- DAST probes the running application: OWASP ZAP in CI against a deployed test environment. Catches what static analysis cannot see: headers, TLS, authentication behavior, and runtime configuration.

## Pipeline placement

Fast scanners gate the pull request: SAST, SCA, IaC, secrets. Slower scanners gate promotion: DAST and full container scans against the release candidate. Nightly scans catch newly disclosed CVEs in code that did not change. A finding that only appears nightly still needs an owner and a due date.

## Gates and triage

Gate on severity and exploitability, not raw counts. Critical and high findings with a fix available block merge. Findings without a fix get a documented exception with an expiry date and a compensating control. Every suppression carries a reason, an owner, and a review date in the repository, visible in code review. Silent suppressions are findings.

Triage by reachability where tooling supports it. A CVE in an unused transitive dependency is not equal to one in the request path. Record the decision either way.

## Evidence

Keep scan reports as build artifacts tied to the commit and image digest. Auditors and customers will ask what was scanned, when, with what result, and what was done about it. If the answer requires rerunning the scan, the evidence does not exist.
