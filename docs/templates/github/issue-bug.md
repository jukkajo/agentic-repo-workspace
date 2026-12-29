---
name: Bug Report
about: Report broken behavior or a regression
title: "fix(<scope>): <short summary>"
labels: ["bug"]
---

### Problem
<!-- Concise description of the defect. -->

### Impact
<!-- Severity, affected users/services, and operational risk if unfixed. -->

### Steps to Reproduce
1. <Step 1>
2. <Step 2>
3. <Observed failure>

### Expected vs. Actual Behavior
* **Expected:** <What should happen>
* **Actual:** <What happens instead — include sanitized logs/errors only, never PII or secrets>

### Environment
* **Repo / Service:** `<repo-or-service>`
* **Branch / Version:** `<commit-or-version>`

### Acceptance Criteria
- [ ] **AC-1:** Root cause fixed without regressing existing behavior.
- [ ] **AC-2:** Regression test added reproducing the failure mode.
