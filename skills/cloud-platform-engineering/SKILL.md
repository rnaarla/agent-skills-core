---
name: cloud-platform-engineering
description: Design and build cloud landing zones and platform foundations on AWS, Azure, or GCP. Use when setting up accounts or subscriptions, IAM and workload identity, VPC or VNet networking, private connectivity, guardrails and policy, cost controls, or the paved road that application teams deploy onto.
---

# Cloud Platform Engineering

Build the platform so application teams inherit secure defaults instead of rediscovering them. Every decision below is recorded as code and as an ADR. No console-only configuration survives review.

## Order of work

1. Establish the account boundary first. Separate production, non-production, security tooling, and shared services into distinct accounts, subscriptions, or projects. Blast radius is set here, not later.
2. Identity before networking. Human access through SSO with MFA and short-lived roles. Workload identity through OIDC federation or managed identity. No long-lived access keys for humans or workloads. Break-glass access is documented, alarmed, and tested.
3. Networking with private defaults. Private subnets for workloads, public subnets only for load balancers and NAT. Private endpoints for managed services. Egress through a controlled path with DNS filtering. Flow logs on from day one.
4. Guardrails as policy, not guidance. Organization policies, SCPs, Azure Policy, or GCP organization policies deny public storage, unencrypted volumes, and regions outside the approved set. Policy violations fail in CI before they fail in audit.
5. Encryption everywhere with managed keys. Customer-managed keys where regulation requires it, with key policies scoped to the workload identity, rotation enabled, and deletion protection on.
6. Tagging and cost allocation from the first resource. Owner, environment, data classification, and cost center are required tags enforced by policy. Budgets with alerts at 50, 80, and 100 percent. Untagged resources are deleted on a schedule, not debated.
7. Observability of the platform itself. Centralized audit logs in a security account that workload teams cannot modify. CloudTrail, Azure Activity Log, or Cloud Audit Logs shipped to immutable storage with retention matching the regulatory requirement.
8. The paved road. Provide one supported path for a new service: repository template, CI pipeline, container or serverless runtime, secrets, telemetry, and dashboards included. Teams that leave the paved road own the consequences in writing.

## Decisions to record

Record provider and region choices with data residency reasoning, the identity model, network topology, key management, backup and disaster recovery targets with tested restore times, and the cost model per environment. A platform decision without a recorded alternative considered is an opinion, not architecture.

## Verification

Prove it, do not assert it. Attempt a denied action and confirm policy blocks it. Restore a backup into an isolated account and time it. Assume a workload role from outside the boundary and confirm it fails. Run a cost report and confirm every resource attributes to an owner. The landing zone is done when these tests pass, not when the diagrams are drawn.
