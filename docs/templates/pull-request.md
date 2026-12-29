### Related Issue
<!-- Use GitHub closing keywords when applicable (e.g. Closes #123), or Jira key (e.g. PROJ-123). Omit if standalone. -->
Closes #<issue_number>

### Problem
<!-- What was missing, limited, or broken in the current implementation and why. -->

### Impact
<!-- Operational, user, or maintenance consequences if left unaddressed. -->

### Solution
<!-- Concrete summary of what changed and how acceptance criteria and constraints were met. -->
* **Core Logic:** <What was added or modified>
* **Data / Interfaces:** <Schema, API, or configuration changes, if any>
* **Compatibility & Edge Cases:** <Defensive fallbacks, limits, or migration notes>

### Security & Privacy <!-- Optional: Include when touching auth, permissions, PII, secrets, or trust boundaries -->
* **Access Control:** <How authorization, tenancy isolation, or scoping is enforced>
* **Logging & Data Handling:** <Audit logging, PII redaction, or secret handling>

### Verification
<!-- Proof that the change works and introduces no regressions. -->
* Tests in `<test_file_or_module>` cover <key scenarios and edge cases>.
* Checks passed: `<command>` (<X> suites / <Y> tests, 0 failures).

### Pre-Submit Checklist
- [ ] Targets the correct base branch (`main` or `develop`).
- [ ] Contains zero real customer identifiers, secrets, or PII (synthetic fixtures only).
- [ ] Diff is clean (no temporary files, caches, or unrelated changes).
