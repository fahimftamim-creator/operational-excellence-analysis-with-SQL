<div align="center">

# 📊 Business Process Optimization<br>& Operational Performance Analysis

**Turning operational data into actionable business insights**

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-0A66C2?style=for-the-badge)
![Focus](https://img.shields.io/badge/Process_Optimization-E8710A?style=for-the-badge)
![Level](https://img.shields.io/badge/Intermediate-6F42C1?style=for-the-badge)

[Overview](#-overview) •
[Insights](#-visual-insights) •
[Recommendations](#-findings--recommendations) •
[SQL](#-sample-sql) •
[Run It](#-how-to-run)

</div>

---

<div align="center">

| 📁 Cases | ✅ Completion | ⏱️ Avg. Turnaround | 🚨 Late Completion | ⏳ Queue vs. Processing |
|:---:|:---:|:---:|:---:|:---:|
| **600** | **83.67%** | **9.18 days** | **68.92%** | **3.52×** |

</div>

## 📌 Overview

**How efficiently does an organization process its internal business requests?**

This project uses PostgreSQL to investigate turnaround time, departmental performance, workflow bottlenecks, waiting time and SLA compliance across **600 business cases**, **2,078 workflow-step records** and **6 departments**.

> [!NOTE]
> This is an independent portfolio project using **synthetic data**. It does not represent the performance of any real organization.

## 🎯 Business Questions

1. Which departments generate the most requests?
2. Which departments have the longest turnaround?
3. Which workflow stages contribute most to waiting time?
4. Is waiting time greater than active processing time?
5. Which process types are most often completed late?
6. Are high-priority cases completed faster?
7. Where should management investigate inefficiencies?

## 🗂️ Data Model

| Table | Records | Purpose |
|---|---:|---|
| `process_cases` | 600 | Case-level information |
| `process_steps` | 2,078 | Workflow-stage performance |
| `departments` | 6 | Department reference data |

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

> [!IMPORTANT]
> The **requesting department** and the **step owner department** represent different responsibilities and are analyzed separately.

## 🔄 Analytical Workflow

```mermaid
flowchart LR
    A[Business Problem] --> B[Exploration] --> C[Validation] --> D[SQL Analysis]
    D --> E[KPIs] --> F[Bottlenecks] --> G[Recommendations] --> H[Reporting]

    style A fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    style H fill:#dcfce7,stroke:#16a34a,color:#14532d
```

**Toolkit:** `SELECT` · `WHERE` · `GROUP BY` · `JOIN` · `CASE WHEN` · `FILTER` · `CTE` · `SUM()` · `AVG()` · `COUNT()` · Window Functions · Timestamp Calculations

## 📈 Visual Insights

### Case Status

```mermaid
pie showData
    title Business Case Status
    "Completed" : 502
    "In Progress" : 72
    "Cancelled" : 26
```

> 💡 Most cases are completed. The in-progress and cancelled cases should still be monitored.

### Queue Time by Workflow Stage

```mermaid
xychart-beta
    title "Total Queue Hours by Workflow Stage"
    x-axis ["Request Logged", "Initial Review", "Approval", "Execution", "Final Verification"]
    y-axis "Queue Hours" 0 --> 18000
    bar [15982.87, 15481.66, 11677.23, 7579.94, 3881.99]
```

> 💡 **Request Logged, Initial Review and Approval** account for about **79%** of recorded queue time.

### Turnaround by Requesting Department

```mermaid
xychart-beta
    title "Average Turnaround (Days)"
    x-axis ["Finance", "Procurement", "Operations", "Warehouse", "Customer Service", "Sales"]
    y-axis "Days" 0 --> 14
    bar [12.37, 10.42, 8.60, 8.35, 8.30, 7.18]
```

> 💡 **Finance** is slowest at **12.37 days**, while **Sales** is fastest at **7.18 days**.

### Late Completion by Process Type

```mermaid
xychart-beta
    title "Late Completion Rate (%)"
    x-axis ["Stock Replenishment", "Customer Order", "Return Request", "Supplier Invoice", "Purchase Request"]
    y-axis "Late Rate (%)" 0 --> 100
    bar [75.20, 70.83, 70.33, 63.81, 62.35]
```

> 💡 **Stock Replenishment** has the highest late rate and deserves further investigation.

### Turnaround by Priority

```mermaid
xychart-beta
    title "Average Turnaround (Days)"
    x-axis ["Critical", "High", "Medium", "Low"]
    y-axis "Days" 0 --> 14
    bar [4.85, 6.95, 9.73, 12.68]
```

> 💡 Higher-priority cases have shorter average turnaround. This is an association, not proof of causation.

### Queue vs. Processing Time

```mermaid
xychart-beta
    title "Recorded Workflow Hours"
    x-axis ["Queue Time", "Processing Time"]
    y-axis "Hours" 0 --> 60000
    bar [54603.69, 15507.55]
```

> 💡 Cases spend far more recorded time **waiting** than being **actively processed**.
>
> *These are aggregated workflow-step hours, not a direct breakdown of end-to-end turnaround.*

## 🧮 KPI Summary

| Volume | Result | | Performance | Result |
|---|---:|---|---|---:|
| Total cases | **600** | | Completion rate | **83.67%** |
| Completed | **502** | | Average turnaround | **9.18 days** |
| In progress | **72** | | Late-completion rate | **68.92%** |
| Cancelled | **26** | | Queue-to-processing ratio | **3.52×** |
| Queue hours | **54,603.69** | | Processing hours | **15,507.55** |

## 🔍 Findings & Recommendations

| Finding | Recommended Investigation |
|---|---|
| 🚦 Early stages hold most queue time | Review intake, initial review and approval handoffs |
| 🏦 Finance has the longest turnaround | Examine workload, process mix and case complexity |
| 📦 Stock Replenishment is most often late | Check dependencies and target-time assumptions |
| ⏳ Queue time exceeds processing time | Review waiting periods and workflow coordination |
| 🏷️ Turnaround differs by priority | Monitor priority allocation and SLA performance |

<details>
<summary><b>🖥️ Proposed management dashboard</b></summary>
<br>

- Total cases received and completed
- Pending case volume
- Average turnaround time
- On-time and late-completion rates
- Department-level performance
- Queue time by workflow stage
- Processing time by department
- Monthly operational trends

</details>

<details>
<summary><b>🛡️ Analytical validation checks</b></summary>
<br>

1. Calculate turnaround only for completed cases with valid completion timestamps.
2. Use completed cases as the denominator for late and on-time rates.
3. Distinguish `SUM(queue_hours)` from `AVG(queue_hours)`.
4. Avoid duplicating case-level records when joining one-to-many workflow data.
5. Separate requesting-department analysis from step-owner analysis.
6. Do not treat correlation or observed differences as proof of causation.

</details>

## 💻 Sample SQL

<details>
<summary><b>Average turnaround time</b></summary>

```sql
SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (completed_at - created_at)) / 86400),
        2
    ) AS avg_turnaround_days
FROM process_cases
WHERE status = 'Completed'
  AND completed_at IS NOT NULL;
```

</details>

<details>
<summary><b>Late-completion rate by process type</b></summary>

```sql
SELECT
    process_type,
    COUNT(*) AS total_completed_cases,
    COUNT(*) FILTER (
        WHERE EXTRACT(EPOCH FROM (completed_at - created_at)) / 86400 > target_days
    ) AS late_cases,
    ROUND(
        COUNT(*) FILTER (
            WHERE EXTRACT(EPOCH FROM (completed_at - created_at)) / 86400 > target_days
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS late_completion_rate
FROM process_cases
WHERE status = 'Completed'
  AND completed_at IS NOT NULL
GROUP BY process_type
ORDER BY late_completion_rate DESC;
```

</details>

## 📁 Repository Structure

```text
sql-business-process-optimization/
├── data/
│   ├── process_cases.csv
│   ├── process_steps.csv
│   └── departments.csv
├── sql/
│   └── Solution.sql
├── reports/
│   └── SQL_Process_Optimization_LinkedIn_Case_Study.pptx
└── README.md
```

## 🚀 How to Run

**Requirements:** PostgreSQL, a SQL editor and the three CSV files.

1. Create a PostgreSQL database named `process_optimization`.
2. Create the three tables using the documented schema.
3. Import the CSV files into their corresponding tables.
4. Open `sql/Solution.sql`.
5. Run the queries and review the results.

## 🧠 Skills Demonstrated

| Technical | Business Analysis |
|---|---|
| PostgreSQL and relational databases | Business-question formulation |
| Joins and aggregations | Process performance measurement |
| CTEs and window functions | Bottleneck and SLA analysis |
| Timestamp and KPI calculations | Reporting and evidence-based recommendations |

## 👤 About the Author

**Fahim Faisal Tamim**<br>
B.Sc. in Industrial and Production Engineering<br>
Jashore University of Science and Technology, Bangladesh

**Areas of development:** Business Analysis · SQL & PostgreSQL · Business Analytics & BI · Process Optimization · ERP & Enterprise Systems

---

<div align="center">

**SQL is not just about extracting data.**<br>
It is about asking the right questions, measuring what matters and turning evidence into better decisions.

*An independent learning and portfolio project using synthetic data. All findings and recommendations are illustrative.*

⭐ **If you found this project useful, consider giving it a star.**

</div>
