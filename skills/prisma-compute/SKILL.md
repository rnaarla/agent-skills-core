---
name: prisma-compute
description: Configure and operate Palo Alto Networks Prisma Cloud Compute for container, host, and serverless workload protection. Use when setting up Defender deployment, image and registry scanning, runtime defense, WAAS, compliance checks, vulnerability management, or twistcli gates in CI. Not the Prisma ORM.
---

# Prisma Cloud Compute

Prisma Cloud Compute protects workloads: containers, hosts, and serverless functions. It is unrelated to the Prisma ORM. Name the product in full in tickets and runbooks to prevent false matches.

## Architecture

The Console is the control plane. Defenders are the agents on hosts, Kubernetes nodes, or as sidecars and serverless wrappers. Decide Defender placement per platform: DaemonSet on Kubernetes, host Defender on VMs, embedded Defender where node access is not available. Console access is SSO with role-based permissions scoped by collection, so teams see and manage only their workloads.

Collections are the organizing unit. Define collections by environment, application, and data classification before writing policy. Policy written against everything protects nothing well.

## Vulnerability management

Scan images in the registry continuously, scan at build with twistcli in CI, and scan running workloads through Defenders. Gate image promotion on severity, fix availability, and days since disclosure, with documented exceptions that expire. Track mean time to remediate critical findings as the headline metric, not total finding count.

## Runtime defense

Start runtime policies in alert mode. Learn normal process, network, and file system behavior per workload, then move to prevent mode workload by workload. A prevent rule that breaks production teaches the organization to disable the tool. Alert-to-prevent promotion is a change-managed decision with the application owner.

Enable WAAS for web-facing workloads: SQL injection, XSS, and API protection rules tuned per application, again alert first, then prevent.

## Compliance

Run compliance checks against CIS benchmarks for Docker, Kubernetes, and hosts, plus custom checks for internal standards. Map results to the regulatory framework in use and export evidence on the audit cadence, not on request. Failed checks get owners and due dates like any other defect.

## Operations

Monitor Defender health as production infrastructure: disconnected Defenders are unprotected workloads and page like it. Upgrade Console and Defenders on a tested cadence. Review policy exceptions monthly; expired exceptions re-enable enforcement automatically.
