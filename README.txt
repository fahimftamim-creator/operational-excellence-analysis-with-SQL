# 📊 Business Process Optimization & Operational Performance Analysis
### A PostgreSQL-Based Business Analytics Case Study

<p align="center">
  <strong>Turning Operational Data into Actionable Business Insights</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-Business%20Analytics-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-Process%20Optimization-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Level-Intermediate%20to%20Advanced-purple?style=for-the-badge" />
</p>

---

## 🚀 01. Project Overview

How efficiently does an organization process its internal business requests?

Where do operational delays occur? Which departments experience longer turnaround times? Are high-priority cases handled more efficiently? And which workflow stages contribute most to overall waiting time?

This project explores these questions through a practical **Business Process Optimization and Operational Performance Analysis** using PostgreSQL.

Working with a relational dataset containing 600 business cases and 2,078 workflow-step records, I investigated operational performance across multiple departments and business processes.

The objective was not simply to retrieve information using SQL, but to transform raw operational records into meaningful KPIs, identify potential process bottlenecks, and develop evidence-based recommendations for management.

> **Project approach:** Business Problem → Data Exploration → SQL Analysis → KPI Measurement → Bottleneck Identification → Business Recommendations

**Data transparency:** All records used in this project are synthetic and created for learning and portfolio demonstration. They do not represent the actual operational data of any organization.

---

## 🎯 02. Business Objectives

The analysis was designed around six major business objectives.

| No. | Business Objective | Analytical Focus |
|---|---|---|
| 01 | Understand business activity | Case volume, status, process types and request channels |
| 02 | Measure operational efficiency | Average turnaround time and completion performance |
| 03 | Identify process bottlenecks | Queue time, processing time and stage-level delays |
| 04 | Evaluate SLA performance | On-time and late completion rates |
| 05 | Investigate operational differences | Department, priority, process type and channel comparisons |
| 06 | Support management decisions | Root-cause investigation and improvement recommendations |

### Key Business Questions

- Which departments generate the highest number of business requests?
- What is the average turnaround time for completed cases?
- Which departments experience the longest turnaround time?
- Which workflow stages contribute most to total waiting time?
- Is waiting time significantly greater than active processing time?
- Which process types have the highest late-completion rates?
- Are high-priority cases completed faster than low-priority cases?
- What operational areas should management investigate first?

---

## 📁 03. Dataset Architecture

The project uses three relational tables.

### Dataset Summary

| Dataset | Records | Purpose |
|---|---:|---|
| `process_cases` | 600 | Business case information |
| `process_steps` | 2,078 | Workflow-stage performance |
| `departments` | 6 | Department reference information |
| **Total** | **2,684** | **Combined records** |

### Table 1: `process_cases`

Contains case-level information.

| Column | Description |
|---|---|
| `case_id` | Unique business case identifier |
| `process_type` | Type of business process |
| `requesting_department_id` | Department submitting the request |
| `priority` | Case priority |
| `request_channel` | Submission channel |
| `created_at` | Case creation timestamp |
| `completed_at` | Case completion timestamp |
| `status` | Current case status |
| `target_days` | Target completion time |
| `estimated_value_bdt` | Estimated business value in BDT |

### Table 2: `process_steps`

Contains workflow-level information.

| Column | Description |
|---|---|
| `step_id` | Unique workflow-step identifier |
| `case_id` | Related business case |
| `step_number` | Workflow sequence |
| `step_name` | Name of the process stage |
| `owner_department_id` | Department responsible for the step |
| `queue_hours` | Time spent waiting |
| `processing_hours` | Active processing time |
| `step_started_at` | Step start timestamp |
| `step_completed_at` | Step completion timestamp |

### Table 3: `departments`

Contains department reference information.

| Column | Description |
|---|---|
| `department_id` | Unique department identifier |
| `department_name` | Department name |
| `manager` | Department manager |

### Database Relationship

The database follows a relational structure:

```mermaid
erDiagram
    DEPARTMENTS ||--o{ PROCESS_CASES : requests
    DEPARTMENTS ||--o{ PROCESS_STEPS : owns
    PROCESS_CASES ||--o{ PROCESS_STEPS : contains

    DEPARTMENTS {
        int department_id PK
        string department_name
        string manager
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
        numeric estimated_value_bdt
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

**Important analytical distinction:** The requesting department and the workflow-step owner department represent different responsibilities. The former submits a case; the latter handles a particular stage.

---

## 🧠 04. Analytical Methodology

The analysis follows a structured business analytics workflow.

### Phase 1 — Business Data Exploration

- Count total business cases.
- Examine case status distribution.
- Identify the most frequent process types.
- Analyze request channels.
- Understand department-level case distribution.

### Phase 2 — Operational Performance Analysis

- Calculate average turnaround time.
- Compare turnaround across departments.
- Analyze turnaround by process type.
- Identify the longest-running completed cases.

### Phase 3 — Process Bottleneck Analysis

- Measure average queue hours.
- Measure average active processing hours.
- Compare waiting time against processing time.
- Identify stages contributing most to total queue hours.
- Investigate departmental waiting-time contributions.

### Phase 4 — KPI and SLA Analysis

- Calculate late-completion percentages.
- Calculate on-time completion rates.
- Rank departments based on on-time performance.
- Compare SLA performance across process types.
- Investigate performance across priority levels.

### Phase 5 — Advanced Business Investigation

- Investigate high turnaround with relatively low active processing time.
- Compare request channels.
- Analyze priority-based turnaround differences.
- Identify potential operational inefficiencies.

### Phase 6 — Management Recommendations

Translate the findings into potential process improvements, monitoring requirements, and operational KPIs.

---

## 💻 05. SQL Techniques Demonstrated

This project demonstrates practical PostgreSQL skills used in business analysis.

| SQL Concept | Application |
|---|---|
| `SELECT` and `WHERE` | Data extraction and filtering |
| `GROUP BY` | Department and process-level analysis |
| `ORDER BY` | Performance ranking |
| `COUNT()` | Case-volume measurement |
| `SUM()` | Total queue-time contribution |
| `AVG()` | Average turnaround and waiting time |
| `MIN()` and `MAX()` | Performance boundaries |
| `FILTER` | Conditional aggregation |
| `CASE WHEN` | Business classification |
| `JOIN` | Combining relational datasets |
| `CTE` | Structuring multi-stage analysis |
| `EXTRACT(EPOCH FROM ...)` | Timestamp-based calculations |
| `NULLIF()` | Safe percentage calculations |
| Window Functions | Ranking and comparative analysis |

### Example: Average Turnaround Time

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

### Example: Late Completion Analysis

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

---

## 📈 06. Key Analytical Findings

The following results were obtained from the synthetic dataset.

### Executive KPI Dashboard

| KPI | Result |
|---|---:|
| Total Business Cases | **600** |
| Completed Cases | **502** |
| In-Progress Cases | **72** |
| Cancelled Cases | **26** |
| Completion Rate | **83.67%** |
| Average Turnaround Time | **9.18 Days** |
| Late Completion Rate | **68.92%** |
| Total Queue Time | **54,603.69 Hours** |
| Total Processing Time | **15,507.55 Hours** |
| Queue-to-Processing Ratio | **3.52×** |

### Finding 01 — Waiting Time Dominates Active Processing Time

<details>
<summary><strong>View analytical insight</strong></summary>

Total queue time is approximately 3.52 times total active processing time.

This indicates that waiting and handoffs are important areas for further operational investigation.

The analysis suggests that improving workflow coordination and reducing unnecessary waiting could be valuable improvement priorities.

</details>

### Finding 02 — Early Workflow Stages Contribute Most to Queue Time

| Process Stage | Total Queue Hours | Share |
|---|---:|---:|
| Request Logged | 15,982.87 | 29.27% |
| Initial Review | 15,481.66 | 28.35% |
| Approval | 11,677.23 | 21.38% |
| Execution | 7,579.94 | 13.88% |
| Final Verification | 3,881.99 | 7.11% |

**Key insight:** The first three stages account for approximately 79% of total recorded queue time.

This makes the intake, initial review, and approval stages important candidates for further process investigation.

### Finding 03 — Department-Level Turnaround Performance

| Requesting Department | Average Turnaround |
|---|---:|
| Finance | 12.37 Days |
| Procurement | 10.42 Days |
| Operations | 8.60 Days |
| Warehouse | 8.35 Days |
| Customer Service | 8.30 Days |
| Sales | 7.18 Days |

**Key insight:** Finance has the highest average turnaround time, while Sales has the lowest.

However, department comparisons should account for differences in workload, process type, and case complexity.

### Finding 04 — Stock Replenishment Has the Highest Late-Completion Rate

| Process Type | Late-Completion Rate |
|---|---:|
| Stock Replenishment | 75.20% |
| Customer Order | 70.83% |
| Return Request | 70.33% |
| Supplier Invoice | 63.81% |
| Purchase Request | 62.35% |

**Key insight:** Stock Replenishment should be prioritized for a deeper investigation into workflow delays and target completion requirements.

### Finding 05 — Priority-Based Turnaround Differences

| Priority | Average Turnaround |
|---|---:|
| Critical | 4.85 Days |
| High | 6.95 Days |
| Medium | 9.73 Days |
| Low | 12.68 Days |

**Key insight:** Higher-priority cases have shorter average turnaround times in this dataset.

This is an observed association, not proof that priority alone causes faster completion.

---

## 🏢 07. Business Recommendations

The purpose of operational analytics is to support better decisions.

Based on the results, the following areas deserve further investigation.

| Identified Area | Recommended Action | Suggested KPI |
|---|---|---|
| Request Logged | Review submission completeness and intake procedures | Average intake queue hours |
| Initial Review | Standardize review requirements and handoffs | Initial review waiting time |
| Approval | Improve approval visibility and escalation processes | Average approval queue hours |
| Stock Replenishment | Investigate delays, dependencies, and target-day assumptions | Stock replenishment on-time rate |
| Department performance | Monitor workload and case complexity | Department-level turnaround |
| Overall workflow | Introduce recurring operational KPI reviews | Average turnaround and on-time rate |

### Proposed Management Dashboard

A future operational dashboard could monitor:

- Total cases received
- Completed and pending cases
- Average turnaround time
- On-time completion rate
- Late-completion rate
- Average queue time
- Average processing time
- Department performance
- Process-stage bottlenecks
- Monthly performance trends

---

## ⚠️ 08. Analytical Considerations and Limitations

Good analysis requires more than writing queries. It also requires validating how the data is structured and how metrics are calculated.

Key considerations in this project:

1. **Completed-case filtering:** Turnaround calculations should include completed cases with valid completion timestamps.
2. **Correct denominators:** On-time and late-completion rates should be calculated against completed cases.
3. **Average versus total:** `AVG(queue_hours)` measures average waiting per step, while `SUM(queue_hours)` measures total waiting-time contribution.
4. **Join duplication:** Joining case-level records directly to multiple workflow-step records can duplicate cases and distort case-level averages. Aggregate at the appropriate level before joining.
5. **Different department roles:** Requesting departments and step-owner departments must be analyzed separately.
6. **Synthetic data:** Findings are illustrative and should not be interpreted as evidence about a real company's performance.
7. **Association versus causation:** Observed differences do not independently establish why performance differs.

---

## 📂 09. Repository Structure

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

Update the filenames and directory names if your actual GitHub repository uses a different structure.

---

## ⚙️ 10. How to Run This Project

### Prerequisites

- PostgreSQL
- pgAdmin, DBeaver, or VS Code with PostgreSQL support
- The three CSV dataset files

### Step 1 — Create the Database

```sql
CREATE DATABASE process_optimization;
```

### Step 2 — Create the Tables

Create the three tables using the column definitions documented in the Dataset Architecture section.

### Step 3 — Import the CSV Files

Import:

- `process_cases.csv` into `process_cases`
- `process_steps.csv` into `process_steps`
- `departments.csv` into `departments`

### Step 4 — Execute SQL Queries

Open `sql/Solution.sql` and execute the analysis queries against the database.

Ensure that your imported column names and data types match the SQL statements.

---

## 🎓 11. Skills Developed

**Technical Skills**
- PostgreSQL
- Relational database analysis
- SQL joins and aggregations
- CTE-based query structuring
- Date and time calculations
- KPI and SLA calculations
- Operational data analysis

**Business Analysis Skills**
- Translating business questions into analytical requirements
- Process performance measurement
- Bottleneck identification
- Department-level performance comparison
- Root-cause investigation
- Evidence-based recommendations
- Management-oriented reporting

**Professional Learning**

This project strengthened my understanding of how a Business Analyst can connect operational workflows, business requirements, SQL-based analysis, and process improvement decisions.

---

## 📊 12. Project Deliverables

| Deliverable | Description |
|---|---|
| SQL Analysis | PostgreSQL queries used throughout the investigation |
| Synthetic Dataset | Three relational CSV datasets |
| Analytical Presentation | Executive-oriented PowerPoint case study |
| GitHub Documentation | This README file |

---

## 👨‍💻 About the Author

**Fahim Faisal Tamim**

B.Sc. in Industrial and Production Engineering  
Jashore University of Science and Technology, Bangladesh

Currently developing practical capabilities in:

- Business Analysis
- SQL and PostgreSQL
- Business Analytics
- Process Optimization
- ERP and Enterprise Systems
- Operational Performance Measurement

**Career Interest:** Business Analytics, Business Intelligence, and Enterprise Process Optimization.

---

## ⭐ Final Takeaway

> **SQL is not just about extracting data. It is about asking the right business questions, measuring what matters, identifying where performance breaks down, and translating evidence into better decisions.**

This case study represents one step in my journey toward becoming a data-driven Business Analyst.

<p align="center">
  <strong>Thank you for visiting this project!</strong>
</p>

<p align="center">
  If you find this project useful, feel free to explore the SQL analysis and share your feedback.
</p>

---

### 📌 Project Disclaimer

This is an independent learning and portfolio project using synthetic data. All findings, KPIs, and recommendations are based exclusively on the illustrative dataset and do not represent actual company performance.
