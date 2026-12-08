---
name: tdd
description: Test-driven development. Use when the user wants to build features or fix bugs test-first, or mentions "red-green" or TDD.
---

# Test-Driven Development

Build the change through a red → green loop, one vertical slice at a time.

Follow the test standards already in the project: its test framework, file layout, naming, helpers, and conventions. Read existing tests before writing new ones.

When exploring the codebase, read `GLOSSARY.md` (if it exists) so test names and interface vocabulary match the project's domain language, and respect ADRs in the area you're touching.

## Seams: where tests go

A **seam** is the public boundary you test at: the interface where you observe behavior without reaching inside.

**Test only at pre-agreed seams.** Before writing any test, write down the seams under test and confirm them with the user. No test is written at an unconfirmed seam. Agreeing the seams up front puts testing effort on the critical paths and complex logic instead of every edge case.

Ask: "What's the public interface, and which seams should we test?" Give each proposed seam a one-line note on what it catches and what it misses.

## Rules of the loop

- **Red before green.** Write one failing test first and run it to see it fail for the expected reason. Then write only enough code to make it pass. Don't anticipate future tests or add speculative features.
- **One slice at a time.** One seam, one test, one minimal implementation per cycle.
- **Vertical, not horizontal.** Never write all the tests first and then all the implementation. Bulk tests verify imagined behavior; each test should respond to what the previous cycle taught you.
- **Refactoring is not part of the loop.** Keep each cycle to red → green; leave refactoring for after the loop.
