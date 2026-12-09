# Testing guidelines


- Give every test a clear purpose. A unit test focuses on one behavior in a given condition; an integration test focuses on a collaboration scenario; an end-to-end test focuses on a user or API flow. Multiple steps and assertions are appropriate when they verify that purpose.
- Group direct method tests by method, including integration tests of a method. Group endpoint or flow tests by endpoint or flow. Add nested scenario groups when they make shared context clearer.
- Prefer `should <expected behavior> when <condition>` for case names. The combined group and case names must communicate the context and outcome; do not repeat context already in a parent group or force `when` when it adds nothing.
- Select cases for meaningful changes in behavior, including relevant success and failure paths. Assert mock interactions when they are part of the behavior or contract, not merely implementation details. Avoid tests that only mirror private implementation details.
- Use parameterized tests for inputs with the same expected outcome. Keep success and failure cases in separate parameterized tests; separate cases when their effects or reasons differ.
- When changing behavior, improve related existing tests that combine unrelated purposes. Apply guard clauses to test code where useful, and avoid conditional test logic that can skip assertions.
- Structure test setup, action, and assertions clearly. Comments in tests are optional; do not require section comments when the structure is already clear.
- Use isolated real infrastructure for integration dependencies whose behavior is in scope. Mock external APIs at the HTTP boundary when testing client integration; dependencies outside the test's purpose may be mocked at an appropriate internal boundary. Do not call real third-party APIs in automated tests.
- If unrelated existing tests fail, investigate enough to distinguish them from regressions, and report the evidence. Fix unrelated failures only when necessary for verification or within the requested scope.

