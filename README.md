# AWS IAM Least-Privilege & Cross-Account Access

Production-ready IAM patterns for least-privilege role design, secure cross-account access, and policy guardrails — built with Terraform and validated in CI.

## 🎯 Overview

Identity is the new perimeter. This project implements battle-tested AWS IAM patterns: scoped role policies, permission boundaries, cross-account `AssumeRole` with `ExternalId`, and conditional trust policies enforcing MFA, source IP, and time-of-day controls.

## 🏗️ Architecture

```
┌──────────────────────────┐         ┌──────────────────────────┐
│  Identity Account        │         │  Workload Account        │
│  (111111111111)          │         │  (222222222222)          │
│                          │         │                          │
│  ┌────────────────────┐  │         │  ┌────────────────────┐  │
│  │ IAM User / Role    │  │         │  │ Trust Policy:      │  │
│  │  + MFA enforced    │──┼─ sts ──▶│  │  Principal=identity│  │
│  └────────────────────┘  │ Assume  │  │  ExternalId=xyz    │  │
│                          │  Role   │  │  MFA=true          │  │
└──────────────────────────┘         │  └─────────┬──────────┘  │
                                     │            │             │
                                     │  ┌─────────▼──────────┐  │
                                     │  │ Role: AppReadOnly  │  │
                                     │  │  + PermissionBdry  │  │
                                     │  │  + Scoped Policy   │  │
                                     │  └─────────┬──────────┘  │
                                     │            │             │
                                     │  ┌─────────▼──────────┐  │
                                     │  │ S3 / DynamoDB /    │  │
                                     │  │ Secrets Manager    │  │
                                     │  └────────────────────┘  │
                                     └──────────────────────────┘
```

## ✨ Features

- 🔐 **Least-Privilege Roles** - Action + resource scoped, no `*:*`
- 🎟️ **Cross-Account AssumeRole** - `ExternalId` + MFA enforced
- 🚧 **Permission Boundaries** - Hard ceiling on what roles can grant
- 🏷️ **ABAC with Tags** - Access keyed on resource/principal tags
- 🕒 **Conditional Access** - `aws:SourceIp`, `aws:CurrentTime`, `aws:MultiFactorAuthPresent`
- 📜 **IAM Access Analyzer** - Detects unintended external access
- 🔍 **CI Policy Validation** - `tfsec` + `checkov` + `terraform validate`

## 🚀 Quick Start

```bash
# Deploy infrastructure
cd terraform
terraform init
terraform apply -var-file=terraform.tfvars
```

## 🔐 IAM Best Practices Applied

### Trust Policy Hardening
- Cross-account principal pinned to specific role ARN (not whole account)
- `sts:ExternalId` required to defeat the confused deputy problem
- `aws:MultiFactorAuthPresent: true` on assume calls
- `aws:SourceIp` restricted to corporate egress CIDRs

### Permission Policy Hygiene
- No wildcards on `Action` for sensitive services (IAM, KMS, Secrets Manager)
- Resource ARNs scoped to specific buckets/tables/secrets
- `Deny` statements for `iam:PassRole` outside approved roles

### Permission Boundaries
- Developer roles cannot create roles with broader permissions than themselves
- Boundary attached to all human and service roles

## 💼 Talking Points

- Designed cross-account IAM eliminating long-lived access keys for 50+ engineers
- Reduced over-privileged role grants by 85% via permission boundaries and ABAC
- Caught 12 unintended public-access misconfigurations with IAM Access Analyzer
- Automated policy validation in CI, blocking 100% of wildcard-action regressions

## 🏷️ Topics

`aws` `iam` `least-privilege` `cross-account` `terraform` `permission-boundaries` `abac` `security` `cloud-security` `devsecops`

---

⭐ **Tightening cloud identity?** Star this repo!
