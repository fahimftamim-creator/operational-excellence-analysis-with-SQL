# Business Process Optimization & Operational Performance Analysis

### PostgreSQL | Business Analytics | Process Improvement

> Turning operational data into actionable business insights.

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-336791?style=flat-square&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-blue?style=flat-square)
![Project](https://img.shields.io/badge/Focus-Process%20Optimization-orange?style=flat-square)
![Level](https://img.shields.io/badge/Level-Intermediate-purple?style=flat-square)

---

## 01. Project Overview

How efficiently does an organization process its internal business requests?

This project investigates operational performance using PostgreSQL and a synthetic business-process dataset containing **600 business cases and 2,078 workflow-step records**.

The analysis focuses on turnaround time, departmental performance, workflow bottlenecks, waiting time, and SLA compliance.

**Analytical objective:** Convert raw operational data into measurable KPIs, identify areas requiring investigation, and develop evidence-based recommendations.

> **Data disclaimer:** This is an independent portfolio project using synthetic data. It does not represent the actual operational performance of any organization.

## 02. Project at a Glance

| Metric | Value |
|---|---:|
| Business cases | 600 |
| Workflow-step records | 2,078 |
| Departments | 6 |
| Completed cases | 502 |
| Completion rate | 83.67% |
| Average turnaround | 9.18 days |
| Late-completion rate | 68.92% |

## 03. Business Questions

- Which departments generate the highest request volume?
- Which departments experience the longest turnaround time?
- Which workflow stages contribute most to waiting time?
- Is waiting time greater than active processing time?
- Which process types have the highest late-completion rates?
- Are high-priority cases completed faster?
- Where should management investigate process inefficiencies?

## 04. Database Architecture

The project uses three relational tables:

| Table | Records | Purpose |
|---|---:|---|
| `process_cases` | 600 | Case-level information |
| `process_steps` | 2,078 | Workflow-stage performance |
| `departments` | 6 | Department reference data |

### Database Relationship Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ PROCESS_CASES : requests
    DEPARTMENTS ||--o{ PROCESS_STEPS : owns
    PROCESS_CASES ||--o{ PROCESS_STEPS : contains

    DEPARTMENTS {
        int department_id PK
        string department_name
    }

    PROCESS_CASES {
        int case_id PK
        string process_type
        int requesting_department_id FK
        string priority
        string request_channel
        timestamp created_at
        timestamp completed_at
        string status
        int target_days
    }

    PROCESS_STEPS {
        int step_id PK
        int case_id FK
        int step_number
        string step_name
        int owner_department_id FK
        numeric queue_hours
        numeric processing_hours
    }
```

**Important:** The requesting department and workflow-step owner department represent different responsibilities and are analyzed separately.

## 05. Analytical Workflow

```mermaid
flowchart TD
    A["Business Problem"] --> B["Dataset Exploration"]
    B --> C["Data Validation"]
    C --> D["SQL Analysis"]
    D --> E["KPI Measurement"]
    E --> F["Bottleneck Identification"]
    F --> G["Business Recommendations"]
    G --> H["Management Reporting"]

    style A fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style H fill:#dcfce7,stroke:#16a34a,color:#14532d
```

### SQL Techniques

`SELECT` · `WHERE` · `GROUP BY` · `JOIN` · `CASE WHEN` · `FILTER` · `CTE` · `SUM()` · `AVG()` · `COUNT()` · Window Functions · Timestamp Calculations

## 06. Visual Analytics

The following charts are rendered directly from Mermaid code. They do not depend on external image hosting.

### 6.1 Case Status Distribution

```mermaid
pie showData
    title Business Case Status
    "Completed" : 502
    "In Progress" : 72
    "Cancelled" : 26
```

**Insight:** Most cases are completed, but the remaining in-progress and cancelled cases should still be monitored.

### 6.2 Queue Time by Workflow Stage

```mermaid
xychart-beta
    title "Total Queue Hours by Workflow Stage"
    x-axis ["Request Logged", "Initial Review", "Approval", "Execution", "Final Verification"]
    y-axis "Queue Hours" 0 --> 18000
    bar [15982.87, 15481.66, 11677.23, 7579.94, 3881.99]
```

**Insight:** Request Logged, Initial Review, and Approval together account for approximately 79% of recorded queue time.

### 6.3 Average Turnaround by Department

```mermaid
xychart-beta
    title "Average Turnaround by Requesting Department"
    x-axis ["Finance", "Procurement", "Operations", "Warehouse", "Customer Service", "Sales"]
    y-axis "Days" 0 --> 14
    bar [12.37, 10.42, 8.60, 8.35, 8.30, 7.18]
```

**Insight:** Finance has the highest average turnaround time at 12.37 days. Sales has the lowest at 7.18 days.

### 6.4 Late Completion by Process Type

```mermaid
xychart-beta
    title "Late Completion Rate by Process Type"
    x-axis ["Stock Replenishment", "Customer Order", "Return Request", "Supplier Invoice", "Purchase Request"]
    y-axis "Late Rate (%)" 0 --> 100
    bar [75.20, 70.83, 70.33, 63.81, 62.35]
```

**Insight:** Stock Replenishment has the highest late-completion rate and deserves further investigation.

### 6.5 Priority-Based Turnaround

```mermaid
xychart-beta
    title "Average Turnaround by Priority"
    x-axis ["Critical", "High", "Medium", "Low"]
    y-axis "Days" 0 --> 14
    bar [4.85, 6.95, 9.73, 12.68]
```

**Insight:** Higher-priority cases have shorter average turnaround times in this dataset. This is an observed association, not proof of causation.

## 07. Executive KPI Dashboard

| KPI | Result |
|---|---:|
| Total business cases | **600** |
| Completed cases | **502** |
| In-progress cases | **72** |
| Cancelled cases | **26** |
| Completion rate | **83.67%** |
| Average turnaround | **9.18 days** |
| Late-completion rate | **68.92%** |
| Total queue time | **54,603.69 hours** |
| Total processing time | **15,507.55 hours** |
| Queue-to-processing ratio | **3.52×** |

### Queue vs. Processing Time

```mermaid
xychart-beta
    title "Recorded Workflow Time Comparison"
    x-axis ["Queue Time", "Processing Time"]
    y-axis "Hours" 0 --> 60000
    bar [54603.69, 15507.55]
```

The recorded queue time is approximately 3.52 times the recorded active processing time. This makes waiting and workflow handoffs important areas for investigation.

*Note: These are aggregated workflow-step hours, not a direct decomposition of end-to-end case turnaround.*

## 08. Key Findings and Recommendations

| Finding | Recommended Investigation |
|---|---|
| Early workflow stages account for most queue time | Review intake, initial review, and approval handoffs |
| Finance has the longest average turnaround | Examine workload, process mix, and case complexity |
| Stock Replenishment has the highest late rate | Investigate dependencies and target completion assumptions |
| Queue time exceeds processing time | Review waiting periods and workflow coordination |
| Priority levels show different turnaround patterns | Monitor priority allocation and SLA performance |

### Proposed Management Dashboard

A future operational dashboard could monitor:

- Total cases received and completed
- Pending case volume
- Average turnaround time
- On-time and late-completion rates
- Department-level performance
- Queue time by workflow stage
- Processing time by department
- Monthly operational trends

## 09. Analytical Validation

The project also considers important SQL quality checks:

1. Calculate turnaround only for completed cases with valid completion timestamps.
2. Use completed cases as the denominator for late and on-time rates.
3. Distinguish `SUM(queue_hours)` from `AVG(queue_hours)`.
4. Avoid duplicated case-level records when joining one-to-many workflow data.
5. Separate requesting-department analysis from step-owner analysis.
6. Avoid interpreting correlation or observed differences as proof of causation.

## 10. Example SQL

### Average Turnaround Time

```sql
SELECT
    ROUND(
        AVG(
            EXTRACT(
                EPOCH FROM (
                    completed_at - created_at
                )
            ) / 86400
        ),
        2
    ) AS avg_turnaround_days
FROM
    process_cases
WHERE
    status = 'Completed'
    AND completed_at IS NOT NULL;
```

### Late Completion Rate

```sql
SELECT
    process_type,
    COUNT(*) AS total_completed_cases,
    COUNT(*) FILTER (
        WHERE
            EXTRACT(
                EPOCH FROM (
                    completed_at - created_at
                )
            ) / 86400 > target_days
    ) AS late_cases,
    ROUND(
        COUNT(*) FILTER (
            WHERE
                EXTRACT(
                    EPOCH FROM (
                        completed_at - created_at
                    )
                ) / 86400 > target_days
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS late_completion_rate
FROM
    process_cases
WHERE
    status = 'Completed'
    AND completed_at IS NOT NULL
GROUP BY
    process_type
ORDER BY
    late_completion_rate DESC;
```

## 11. Repository Structure

```text
sql-business-process-optimization/
│
├── data/
│   ├── process_cases.csv
│   ├── process_steps.csv
│   └── departments.csv
│
├── sql/
│   └── Solution.sql
│
├── reports/
│   └── SQL_Process_Optimization_LinkedIn_Case_Study.pptx
│
└── README.md
```

## 12. How to Run

**Requirements:** PostgreSQL, a SQL editor, and the three CSV files.

1. Create a PostgreSQL database named `process_optimization`.
2. Create the three tables using the documented schema.
3. Import the CSV files into their corresponding tables.
4. Open `sql/Solution.sql`.
5. Execute the queries and review the results.

## 13. Skills Demonstrated

**Technical:** PostgreSQL, relational databases, joins, aggregations, CTEs, window functions, timestamp calculations, KPI calculations.

**Business Analysis:** Business-question formulation, process performance measurement, bottleneck investigation, SLA analysis, operational reporting, and evidence-based recommendations.

## 14. About the Author

**Fahim Faisal Tamim**

B.Sc. in Industrial and Production Engineering  
Jashore University of Science and Technology, Bangladesh

Areas of professional development:

- Business Analysis
- SQL and PostgreSQL
- Business Analytics and BI
- Process Optimization
- ERP and Enterprise Systems

---

> **Final takeaway:** SQL is not just about extracting data. It is about asking the right business questions, measuring what matters, identifying operational challenges, and translating evidence into better decisions.

*An independent learning and portfolio project using synthetic data. All findings and recommendations are illustrative.*
