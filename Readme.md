Digital Controller — Task 01: Specify Logic
Internship: Swynex Technologies — VLSI Design Internship
Repository: digital-controller-task-01
Scope: Standalone logic specification and validation report (no testbench required for this task)
Overview

This repository documents the logic specification and validation checks for a simulated digital controller derived from the 16-row dataset in input/practice-data.csv (T01–T16) and signal definitions in input/data-dictionary.csv. Original input files are preserved without modification.

Repository Layout
input/: Untouched reference inputs (practice-data.csv, data-dictionary.csv).
output/: Complete 16-row truth table specification (truth_table.csv).
DECISION/: Assumptions and design notes (assumption.csv, design decision.csv).
validation/: Validation log with expected vs. observed outcomes and evidence (validation_results.csv).
README.md: Summary report for Task 01.
Logic Rule

Across T01–T16 in input/practice-data.csv, the output is 1 only when reset = 0, enable = 1, input_a = 1, and input_b = 1 (row T08), and 0 in all other cases.

$$\text{output} = (\neg \text{reset}) \land \text{enable} \land \text{input\_a} \land \text{input\_b}$$
Rules and Assumptions
Reset (reset = 1): Active-high; forces output to 0.
Enable (enable = 0): Keeps output at 0 without holding prior state.
Valid Inputs: Binary signals must be 0 or 1.
Bad Data Policy: Missing or out-of-range values are explicitly flagged (FLAG_MISSING, INVALID_RANGE) rather than silently coerced to 0.

| test_id | test_case | expected | observed | pass_fail | evidence |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T01 | Normal input | 1 | 1 | PASS | `reset=0, enable=1, input_a=1, input_b=1 -> 1` (matches `T08`) |
| T02 | Missing or empty input | `FLAG_MISSING` | `FLAG_MISSING` | PASS | Blank `input_a` flagged, not set to `0` |
| T03 | Constraint violation | `INVALID_RANGE` | `INVALID_RANGE` | PASS | `input_a=2` rejected (outside `0/1`) |
```[cite: 2]

