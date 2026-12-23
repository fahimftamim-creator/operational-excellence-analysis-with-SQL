WEEK 01 — PROCESS OPTIMIZATION
Scenario: A fictional multi-department company wants to reduce turnaround time and improve process efficiency.

Files:
- process_cases.csv: one row per business case/request
- process_steps.csv: one row per process step; multiple rows per case
- departments.csv: department lookup table

Suggested PostgreSQL import table names:
process_cases, process_steps, departments

Important:
- All records are synthetic and created for SQL practice.
- Currency is BDT.
- Dates cover 2026.
- A completed case has completed_at populated; other statuses may have NULL.
- queue_hours measures waiting time before work starts.
- processing_hours measures active work time.

Business questions:
1. How many cases were submitted by process type and status?
2. What is the average turnaround time in days for completed cases by department?
3. Which departments have the highest average queue time?
4. What percentage of completed cases missed their target_days?
5. Which process types have the highest late-completion rate?
6. Which individual process steps contribute the most waiting time?
7. Compare average queue time with processing time by department.
8. Rank departments by on-time completion rate.
9. Find the 10 cases with the longest turnaround time.
10. Recommend three process improvements supported by your findings.

Rules:
- Exclude non-completed cases from turnaround-time calculations.
- Use NULL-safe logic where appropriate.
- Clearly state the denominator for every percentage.
- Do not assume correlation proves causation.
