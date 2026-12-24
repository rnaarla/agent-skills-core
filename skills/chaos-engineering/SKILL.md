---
name: chaos-engineering
description: Design and run chaos engineering experiments and game days. Use when testing resilience with fault injection, pod or instance termination, latency and packet loss, dependency failure, region or availability zone evacuation, using Litmus, Chaos Mesh, Gremlin, or cloud-native fault injection, with hypotheses, blast radius controls, and abort criteria.
---

# Chaos Engineering

Chaos engineering is controlled experimentation on a system you already observe. If you cannot see the failure, you are not running an experiment, you are causing an outage. Observability and SLOs come first.

## Preconditions

- A defined steady state: the SLI values that mean the system is healthy, measured before, during, and after.
- Dashboards and alerts that would fire if the experiment escapes its blast radius.
- A rollback or abort mechanism tested before the experiment starts.
- Written approval for production experiments, with a named experiment owner and a named abort authority who is not the experiment owner.

## Experiment design

State the hypothesis in falsifiable form: when X fails, the system maintains Y within Z. Define blast radius explicitly: one pod, one availability zone, one percent of traffic, one non-critical dependency. Define abort criteria as numbers, not feelings: error budget burn rate, p99 latency ceiling, or queue depth that stops the experiment automatically where the tooling supports it.

Start in non-production. Graduate to production only at the smallest blast radius that produces evidence, during business hours, with the team watching. Increase one variable at a time: scope, duration, or fault severity, never two.

## Fault catalogue

Compute: terminate pods and instances, drain nodes, simulate spot interruption. Network: inject latency, packet loss, DNS failure, and dependency timeouts. Dependency: fail a downstream service, a database replica, a cache, a queue consumer. Data: delay replication, fill a disk, expire a certificate in staging. Region: evacuate an availability zone, then rehearse region failover as a game day, not a surprise.

Tools are interchangeable, the discipline is not: Litmus or Chaos Mesh on Kubernetes, Gremlin for managed experiments, AWS Fault Injection Service, Azure Chaos Studio, or GCP fault injection where cloud-native is preferred.

## Game days

A game day tests people and process, not only systems. Inject the fault without telling responders which one. Measure time to detect, time to mitigate, and whether the runbook worked. The output is a list of owned fixes with dates, not a score.

## After every experiment

Compare observed behavior with the hypothesis. Every surprise becomes a tracked defect or a documented accepted risk. Update runbooks, alerts, and architecture decisions from what was learned. An experiment that produces no change in the system or the documentation was entertainment.
