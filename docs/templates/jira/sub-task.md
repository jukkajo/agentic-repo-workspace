<!-- Jira REST API v2 uses Jira Wiki Markup (h2., h3., *bold*, #* nested lists). Do NOT use Markdown # headings or {info}/{warning} panels. -->

h2. Problem Statement
*Target Repository / Service:* {{<repo-or-service>}}

<Specific technical gap or slice of the parent Story that this sub-task delivers.>

h2. Impact & Constraints
* *Operational Impact:* <What breaks or degrades if omitted or implemented incorrectly>
* *Invariants:* <Backward compatibility, idempotency, or tenancy constraints>

h2. Technical Blueprint
*Note:* Verify exact file paths, module syntax, and function signatures against the live repository before implementing.

* *Interfaces / Contracts:* <API, schema, event payload, or config changes>
* *Touchpoints:* {{<module-or-path>}}

h2. Acceptance Criteria
# *AC-1 (Core Logic):* <Concrete deliverable>
#* <Expected error or fallback behavior>
# *AC-2 (Data / Schema):* <Payload, validation, or persistence requirement>
# *AC-3 (Edge Cases & Limits):* <Boundary conditions and defensive guards>

h2. Security & Privacy
* *Access Control:* <RBAC, scoping, or trust-boundary requirement (or N/A)>
* *Data Handling:* <Zero real customer identifiers/PII in logs, tests, or fixtures>

h2. Verification
# Unit and integration tests cover all ACs and failure paths.
#* Test command: {{<test-command>}}
