---
name: Technical Task
about: Scoped implementation task or sub-issue for a single repository
title: "<type>(<scope>): <short summary>"
labels: ["task"]
---

### Parent Issue
<!-- Link parent feature/epic issue if applicable; omit if standalone. -->
Parent: #<parent_issue_number>

### Target Repository / Service
* **Repo / Service:** `<repo-or-service>`

### Problem Statement
<!-- Specific technical gap, refactor, or requirement this task addresses. -->

### Impact & Constraints
<!-- Blast radius, backward-compatibility rules, or invariants that must hold. -->

### Implementation Notes
<!-- High-level contracts, interfaces, or touchpoints (verify exact paths/signatures against live code). -->
* **Interfaces / Contracts:** <API endpoints, events, schemas, or CLI flags>
* **Key Touchpoints:** `<module-or-directory>`

### Acceptance Criteria
- [ ] **AC-1:** <Core behavior implemented>
- [ ] **AC-2:** <Edge cases and error handling covered>
- [ ] **AC-3:** <Unit/integration tests added and passing>

### Security & Privacy <!-- Optional: Include when touching auth, PII, secrets, or trust boundaries -->
* <Access control, redaction, or validation requirement>

### Verification
* Run `<test-or-lint-command>` with 0 failures.
