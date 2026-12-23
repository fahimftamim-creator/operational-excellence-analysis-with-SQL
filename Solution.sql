-- Part A — Business overview

--- How many total business cases were submitted?
SELECT
    COUNT(DISTINCT(case_id)) AS total_buisness_cases
FROM
    process_cases

---How many cases are Completed, In Progress, and Cancelled?
SELECT 
    COUNT (*) FILTER (WHERE status='Completed') AS completed_cases,
    COUNT (*) FILTER (WHERE status='In Progress') AS In_Progress_cases,
    COUNT (*) FILTER (WHERE status='Cancelled') AS Cancelled_cases
FROM
    process_cases

--- How many cases were submitted by each process type?
SELECT 
    COUNT (*) FILTER (WHERE process_type='Customer Order') AS customer_ordered_process,
    COUNT (*) FILTER (WHERE process_type='Purchase Request') AS purchase_request_process,
    COUNT (*) FILTER (WHERE process_type='Return Request') AS return_request_process,
    COUNT (*) FILTER (WHERE process_type='Stock Replenishment') AS stock_replenishmnet_process,
    COUNT (*) FILTER (WHERE process_type='Supplier Invoice') AS supplier_invoice_process
FROM
    process_cases


----Which departments received the highest number of cases?
SELECT
    departments.department_name,
    COUNT(DISTINCT(process_cases.case_id)) AS total_cases,
    process_cases.process_type
FROM
    departments
left JOIN
    process_cases ON
    departments.department_id=process_cases.requesting_department_id 
group by
    departments.department_name,
    process_cases.process_type

---How many cases were submitted through each request channel?
SELECT 
    COUNT (*) FILTER (WHERE request_channel='Email') AS emai_channel,
    COUNT (*) FILTER (WHERE request_channel='ERP') AS ERP_channel,
    COUNT (*) FILTER (WHERE request_channel='Manual Form') AS manual_form_channel,
    COUNT (*) FILTER (WHERE request_channel='Portal') AS portal_channel
    
FROM
    process_cases




----Part B — Operational performance

--Calculate the average turnaround time in days for completed cases.
SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (completed_at - created_at)) / 86400),
        2
    ) AS avg_turnaround_days
FROM
    process_cases
WHERE
    status = 'Completed'
    AND completed_at IS NOT NULL;



---Calculate average turnaround time by department.Which department has the highest average turnaround time?
SELECT
    departments.department_name,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (completed_at-created_at))/86400),2
    ) AS avg_turnaround_days
FROM
    departments
left JOIN
    process_cases ON
    departments.department_id=process_cases.requesting_department_id
group by
    departments.department_name
Order BY
    avg_turnaround_days desc
LIMIT
    1

----Calculate the average turnaround time by process type. Find the 10 cases with the longest turnaround time.
SELECT
    case_id,
    process_type,
    ROUND(
        (EXTRACT(EPOCH FROM (completed_at - created_at)) / 86400),
        2
    ) AS turnaround_days
FROM
    process_cases
WHERE
    completed_at IS NOT NULL
ORDER BY
    turnaround_days DESC
LIMIT 10;




---Part C — Process bottlenecks


---Calculate average queue hours by department.
SELECT
    departments.department_name,
    ROUND(AVG(queue_hours),2) AS avg_queue_hours
FROM
    departments
left JOIN
    process_steps ON 
    departments.department_id=process_steps.owner_department_id
group BY
    departments.department_name
ORDER BY
    avg_queue_hours DESC

---Calculate average processing hours by department.
SELECT
    departments.department_name,
    ROUND(AVG(processing_hours),2) AS avg_processing_hours
FROM
    departments
left JOIN
    process_steps ON 
    departments.department_id=process_steps.owner_department_id
group BY
    departments.department_name
ORDER BY
    avg_processing_hours DESC

---Which process stage has the highest average waiting time?Compare total queue hours against total processing hours.
SELECT 
    step_name,
    step_number,
    ROUND(AVG(queue_hours), 2) AS avg_waiting_hours,
    ROUND(SUM(queue_hours), 2) AS total_queue_hours,
    ROUND(SUM(processing_hours), 2) AS total_processing_hours
FROM process_steps
GROUP BY step_name,
    step_number
ORDER BY avg_waiting_hours DESC;

---Identify the departments contributing the most to total waiting time.
SELECT
    departments.department_name,
    ROUND(AVG(queue_hours),2) AS avg_waiting_hours
FROM
    departments
left JOIN
    process_steps ON 
    departments.department_id=process_steps.owner_department_id
group BY
    departments.department_name
ORDER BY
    avg_waiting_hours DESC



----Part D — KPI analysis

----Calculate the percentage of completed cases that missed their target_days.

WITH completed_case_analysis AS (
    SELECT
        case_id,
        process_type,
        target_days,
        EXTRACT(
            EPOCH FROM (completed_at - created_at)
        ) / 86400 AS turnaround_days
    FROM
        process_cases
    WHERE
        status = 'Completed'
        AND completed_at IS NOT NULL
),

missed_target_summary AS (
    SELECT
        process_type,
        COUNT(*) AS total_completed_cases,
        COUNT(*) FILTER (
            WHERE turnaround_days > target_days
        ) AS missed_target_cases
    FROM
        completed_case_analysis
    GROUP BY
        process_type
)

SELECT
    process_type,
    total_completed_cases,
    missed_target_cases,
    ROUND(
        missed_target_cases * 100.0 /
        NULLIF(total_completed_cases, 0),
        2
    ) AS missed_target_percentage
FROM
    missed_target_summary
ORDER BY
    missed_target_percentage DESC;


-----Calculate on-time completion rates by department.Rank departments based on their on-time completion rates.
SELECT
    departments.department_name,
    COUNT(process_cases.case_id) AS total_completed_cases,
    ROUND(
        COUNT(*) FILTER (
            WHERE
                EXTRACT(EPOCH FROM (
                    process_cases.completed_at - process_cases.created_at
                )) / 86400 <= process_cases.target_days
        ) * 100.0 / NULLIF(COUNT(process_cases.case_id), 0),
        2
    ) AS on_time_completion_rate
FROM
    departments
LEFT JOIN
    process_cases ON
    departments.department_id = process_cases.requesting_department_id
    AND process_cases.status = 'Completed'
    AND process_cases.completed_at IS NOT NULL
GROUP BY
    departments.department_name
ORDER BY
    on_time_completion_rate DESC NULLS LAST;

----Which process type has the highest late-completion rate?
SELECT
    process_type,
    COUNT(*) AS total_completed_cases,
    ROUND(
        COUNT(*) FILTER(
            WHERE
                EXTRACT(EPOCH FROM(completed_at-created_at))/86400 > target_days
        )*100/NULLIF(COUNT(*),0),2
    ) AS late_completion_rate
FROM
    process_cases
WHERE
    status ='Completed' AND
    completed_at IS NOT NULL
GROUP BY
    process_type
ORDER BY
    late_completion_rate desc

---Compare completion performance across priority levels.

SELECT
    priority,
    COUNT(*) AS total_completed_cases,
    ROUND(
        COUNT(*) FILTER(
            WHERE
                EXTRACT(EPOCH FROM(completed_at-created_at))/86400 <= target_days
        )*100/NULLIF(COUNT(*),0),2
    ) AS on_time_completion_rate
FROM
    process_cases
WHERE
    status ='Completed' AND
    completed_at IS NOT NULL
GROUP BY
    priority
ORDER BY
    on_time_completion_rate desc


---Part E — Advanced business investigation

---Find departments with high average turnaround time but relatively low processing time.
SELECT
    departments.department_name,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                process_cases.completed_at - process_cases.created_at
            )) / 3600
        ), 2
    ) AS avg_turnaround_time,
    ROUND(
        AVG(process_steps.processing_hours), 2
    ) AS avg_processing_time
FROM
    departments
LEFT JOIN
    process_cases ON
    departments.department_id = process_cases.requesting_department_id
    AND process_cases.status = 'Completed'
    AND process_cases.completed_at IS NOT NULL
LEFT JOIN
    process_steps ON
    process_cases.case_id = process_steps.case_id
GROUP BY
    departments.department_name
ORDER BY
    avg_turnaround_time DESC,
    avg_processing_time ASC

---Identify process stages responsible for the largest share of total queue time.
SELECT
    step_name,
    step_number,
    ROUND(SUM(queue_hours),2) AS total_queue_hours
FROM
    process_steps
GROUP BY
    step_name,
    step_number
ORDER BY
    total_queue_hours desc

--- Compare turnaround time for different request channels.
SELECT
    request_channel,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                completed_at - created_at
            )) / 86400
        ), 2
    ) AS avg_turnaround_days
FROM
    process_cases
WHERE
    status = 'Completed'
    AND completed_at IS NOT NULL
GROUP BY
    request_channel
ORDER BY
    avg_turnaround_days DESC;

SELECT
    request_channel,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                completed_at - created_at
            )) / 86400
        ), 2
    ) AS avg_turnaround_days
FROM
    process_cases
WHERE
    status = 'Completed'
    AND completed_at IS NOT NULL
GROUP BY
    request_channel
ORDER BY
    avg_turnaround_days DESC;

---Investigate whether high-priority cases are completed faster than low-priority cases.
SELECT
    process_cases.priority,
    COUNT(process_cases.case_id) AS total_completed_cases,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                process_cases.completed_at - process_cases.created_at
            )) / 86400
        ), 2
    ) AS avg_turnaround_days,
    ROUND(
        MIN(
            EXTRACT(EPOCH FROM (
                process_cases.completed_at - process_cases.created_at
            )) / 86400
        ), 2
    ) AS fastest_case_days,
    ROUND(
        MAX(
            EXTRACT(EPOCH FROM (
                process_cases.completed_at - process_cases.created_at
            )) / 86400
        ), 2
    ) AS slowest_case_days
FROM
    process_cases
WHERE
    process_cases.status = 'Completed'
    AND process_cases.completed_at IS NOT NULL
GROUP BY
    process_cases.priority
ORDER BY
    avg_turnaround_days ASC;