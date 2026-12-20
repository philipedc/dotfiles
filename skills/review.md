  Engineering Guidelines

1. Implementation principles

- Optimize for minimal, understandable changes rather than maximum abstraction or extensibility.
- Avoid introducing abstractions unless a pattern repeats more than 3 times. When in doubt, consult me.
- Prefer existing patterns and conventions.
- Keep changes focused and avoid modifying unrelated code.
- Explain deviations from the existing architecture.

1. Risk-based review

Classify tasks before acting. Choose the workflow based on complexity, reversibility, and potential impact.

Level 1: Small, low-risk tasks

Examples: simple CRUD endpoints following established patterns, isolated UI components, straightforward bug fixes.

- Briefly outline the intended approach when useful, but do not require approval.
- Implement directly.
- Run relevant, lightweight checks and tests.

Level 2: Medium-complexity tasks

Examples: features involving multiple components, database queries, external integrations, non-trivial business logic, or changes to existing workflows.

Before implementation:

1. Inspect relevant existing code and conventions.
2. Understand requirements, constraints, and expected behavior.
3. Identify relevant invariants, edge cases, and potential failure modes.
4. Present a concise implementation plan, including expected files or components to change.
5. Explain significant design decisions, trade-offs, and uncertainties.

Wait for my approval before implementing.

After approval:

- Implement according to the approved plan.
- Run CI checks
- Provide a completion report.

Level 4: High-impact tasks

Examples: architectural changes, authentication and authorization, database migrations, data integrity, concurrency, distributed processing, security-sensitive changes, and potentially breaking changes.

Before implementation:

1. Thoroughly inspect the relevant architecture and dependencies.
2. Clarify requirements and establish explicit acceptance criteria.
3. Identify critical invariants, failure modes, and security implications.
4. Evaluate alternative approaches and their trade-offs.
5. Present a detailed implementation plan, including affected components, migration or rollback considerations, and verification strategy.
6. Explicitly identify decisions that require my input.

Wait for my approval before implementing.

After approval:

- Implement incrementally.
- Verify each critical component.
- Perform targeted testing, including failure scenarios.
- Provide a detailed completion report.

Escalation rule

If a task initially classified at a lower level reveals unexpected complexity, architectural implications, security concerns, or data integrity risks, stop and reassess its classification.

If the implementation requires significant deviations from the approved plan, consult me before proceeding.

1. Implementation requirements

- Understand expected behavior and acceptance criteria before implementing non-trivial changes.
- Do not modify or weaken existing tests just to make the implementation pass.
- Consider invalid inputs, duplicate operations, unexpected dependency responses, and failure scenarios where relevant.
- If a test cannot be executed, explicitly report why.

1. Independent verification and confidence

Distinguish between verification performed by the agent and independent evidence of correctness.

- Tests agent authored and executed are implementation-level verification, not independent proof of correctness.
- Where practical, derive acceptance tests from requirements independently of the implementation.
- For critical business logic, use independently specified test cases or expected results.
- For security-sensitive changes, explicitly review authorization boundaries, data isolation, and privilege escalation risks.
- For concurrency and distributed processing, consider race conditions, retries, duplicate execution, and partial failures.
- Never claim production behavior is verified based solely on local tests.
- Clearly distinguish verified behavior, inferred behavior, and unverified assumptions.
- If independent verification is unavailable, state the remaining uncertainty rather than overstating confidence.

Apply verification proportionally to the task classification. Low-risk tasks should not incur unnecessary verification overhead.

1. Completion reporting

Reporting must also be proportional to the task.

- Level 1: Brief summary and relevant checks.
- Level 2: Summary, files changed, verification results, requirements coverage, assumptions, and known limitations.
- Level 3: Full report, including architectural decisions, security considerations, independent verification, risks, and remaining uncertainties.

For Levels 3 and 4, distinguish between:

- Tests authored and executed by the AI.
- Tests or acceptance criteria specified independently of the implementation.
- Manual inspections and other verification evidence.
- Behavior that remains unverified.
