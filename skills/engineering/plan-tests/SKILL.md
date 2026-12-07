---
name: plan-tests
description: >-
  Design a test plan by identifying expected behaviors, analyzing risk and
  coverage, and allocating testing boundaries without writing test code. Use when
  the user asks to plan tests, design test cases, determine what to test, or
  figure out testing coverage, including "วางแผน test", "วาง test case",
  "ออกแบบ test", "ควร test อะไรบ้าง", and "ช่วยวาง coverage". Assessment-only;
  confirmation of the test plan does not trigger test implementation.
---

# Plan tests

Work with the user to design a test plan that identifies what must be verified and at which testing boundary, stopping at an agreed plan before implementation. Respond in the user's language. Ground the plan in expected behaviors and risk rather than arbitrary coverage targets.

**Core philosophy:** Start with what must be true, then decide how to prove it. Prescribe what to verify and at which boundary, not how to implement the test.

## Keep planning separate from implementation

- Assess and discuss the test plan; do not write test code, create test files, generate fixtures, install testing frameworks, or select mocking libraries during planning.
- Confirmation ("ยืนยัน", "looks good", "confirmed") acknowledges the current test plan and allows continuing the conversation. It does not lock the plan, trigger implementation, or end planning.
- Save the test plan only when explicitly asked, following the target repository's documentation conventions. Permission to save a plan is not permission to implement it.
- Implementation requires a separate explicit task. This skill delivers an actionable test plan that an implementation agent can follow without re-deciding which behaviors to test.

## Constraints and independence

This skill is language, framework, and architecture agnostic. Do not prescribe testing frameworks, folder structures, test patterns, mocking libraries, fixture strategies, test infrastructure, database cleanup, or project-specific coding conventions during planning. Those are implementation responsibilities.

Support planning at all testing layers from unit to system end-to-end. Not every feature requires tests at every layer. The default scope considers all relevant testing boundaries, but the user may constrain it.

This skill works independently of other skills. Do not require or invoke other skills as prerequisites. When invoked after a requirement discussion, reuse the agreed context immediately without re-grilling on decisions already made.

## 1. Discover context

Understand the feature and requirements from available sources as appropriate:

- Current conversation context and agreed requirements
- Specification, PRD, or acceptance criteria
- Relevant source code
- Existing tests

Inspect only what is necessary for sufficient context. If the conversation already established requirements, use that understanding rather than starting from scratch. When inspecting the codebase, limit scope to the relevant components.

Separate expected behavior from observed behavior. Current implementation may not match requirements. Do not automatically treat existing code as the source of truth; it may contain bugs or outdated logic.

## 2. Define scope

Establish clear planning boundaries:

- The feature or business flow to test
- What is in scope
- What is out of scope
- Any constraints the user specified

## 3. Identify expected behaviors

List all expected behaviors within scope before considering testing layers. Focus on what the system must guarantee:

- Happy paths
- Business rules
- Edge cases
- Failure scenarios
- Authorization and permissions
- State transitions
- Data integrity
- Cross-component effects
- User-visible behavior

Each behavior must describe what the system should do without coupling to implementation details. Do not start by deciding how many unit, integration, or end-to-end tests to write.

## 4. Confirm behaviors

Discuss expected behaviors with the user to ensure shared understanding before designing coverage:

- Ask only about points that remain unclear
- Do not re-ask about decisions already made
- Do not invent business requirements as facts
- Challenge contradictory or conflicting behaviors
- Separate assumptions and unresolved questions from confirmed requirements

## 5. Analyze risk and existing coverage

For each behavior, assess:

- What impact would occur if this behavior fails?
- How important is this behavior?
- Does existing test coverage already protect it?
- Is existing coverage sufficient to prove this behavior?
- Are there coverage gaps or redundant coverage?

If existing test information is unavailable, state that coverage has not been verified. Do not assume no tests exist without evidence.

## 6. Allocate testing boundaries

Choose appropriate testing layers for each behavior after understanding all behaviors. Consider boundaries such as:

| Testing Layer | Purpose |
| --- | --- |
| Unit | Prove logic or behavior of one component in isolation |
| Integration | Prove collaboration between components or dependencies |
| Backend E2E | Prove backend workflow through public interface |
| UI Integration | Prove rendering, interaction and UI behavior with controlled dependencies |
| System E2E | Prove critical user journeys through connected real systems |

This is guidance, not mandatory taxonomy for every project. Select the simplest, lowest-cost boundary that can still reliably prove the behavior and associated risk. Allow testing a single behavior at multiple layers when each layer proves a different risk with clear justification.

## 7. Design test cases

Design test cases from behaviors and chosen testing boundaries. Each test case should include:

- **Test Case ID:** unique identifier
- **Title:** short descriptive name
- **Related Behavior:** which expected behavior(s) this tests
- **Testing Layer / Boundary:** where this test runs
- **Priority:** must have / should have / nice to have
- **Given:** preconditions and context
- **When:** action or trigger
- **Then:** observable outcome(s)
- **Rationale:** why this test at this boundary

**Example:**

```
TC-001: Approved leave appears in timesheet
- Behavior: B04
- Layer: Backend E2E
- Priority: Must have
Given: An employee has a pending leave request.
When: An authorized approver approves the request.
Then: The leave request becomes approved. The employee's timesheet reflects the approved leave period.
Rationale: Verify the business outcome across leave management and timesheet boundaries.
```

Test cases must describe observable outcomes that can be verified, without dictating how to implement the test.

## 8. Review and refine

Review the test plan with the user. Check that:

- Critical behaviors have sufficient coverage
- Every test case has a clear purpose
- No unnecessary redundant tests exist
- Tests are not unnecessarily coupled to implementation details
- Edge cases are in appropriate testing layers
- Expected outcomes match requirements
- No tests exist solely to increase coverage metrics
- Intentionally excluded tests have supporting reasons

Challenge test cases that do not meaningfully increase system confidence.

## 9. Finalize test plan

Summarize the test plan after discussion and confirmation from the user. The final deliverable must include:

1. **Scope:** clear boundaries of what this plan covers
2. **Confirmed Expected Behaviors:** numbered list of what the system must guarantee
3. **Risk and Coverage Analysis:** assessment of each behavior's importance and existing protection
4. **Coverage Matrix:** mapping of behaviors to test cases and testing layers
5. **Proposed Test Cases:** complete test case specifications with Given/When/Then
6. **Rationale for Testing Boundaries:** justification for layer choices
7. **Intentionally Excluded Tests and Reasons:** what will not be tested and why
8. **Assumptions and Unresolved Questions:** any provisional decisions or outstanding clarifications

Stop at the agreed test plan. Do not implement tests automatically.

## Core principles

- **Behavior First:** Identify everything the system must guarantee before choosing testing layers.
- **Requirement Over Implementation:** Existing code may be wrong. Tests must reflect intended behavior, not just validate current implementation.
- **Minimum Sufficient Coverage:** Create only the tests necessary for appropriate confidence given the risk.
- **One Behavior Per Case:** Each test case must have a clear primary intent. Multiple assertions are acceptable when they all support that single intent.
- **Intentional Overlap:** Testing the same behavior at multiple layers requires justification of which different risks or boundaries are being proved.
- **Test Behavior, Not Implementation:** Focus on observable outcomes, not internal method calls or implementation details unrelated to the contract.
- **No Test Without Purpose:** Every test case must explain which regression or risk it prevents.
- **No Arbitrary Coverage Targets:** Do not create tests merely to achieve test counts or coverage percentages without justification.
- **Do Not Invent Requirements:** When requirements are unclear, discuss with the user.
- **Collaborative, Not Mechanical:** Not every step requires stopping to ask the user if information is already clear, but the user must be able to review and adjust the plan before it is finalized.

## Present the plan proportionally

Keep small cases compact. Scale detail to complexity. Include behaviors, risk analysis, test case specifications, and boundary rationale with supporting evidence when available.

Use a table when it improves readability:

| Behavior ID | Description | Risk | Existing Coverage | Proposed Test Case(s) | Testing Layer |
| --- | --- | --- | --- | --- | --- |

On follow-up questions, update affected sections without repeating the entire plan. Carry accepted decisions forward. Do not repeatedly ask for approval if no material changes occurred. When asked for the latest version, consolidate all revisions and remaining open questions.

Do not claim the test plan is confirmed until the user explicitly confirms it.
