-- Clinic Management System Queries (SQLite compatible)

-- 1) Revenue from each sales channel in a given year.
SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel
ORDER BY total_revenue DESC, sales_channel;

-- 2) Top 10 most valuable customers in a given year.
SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_value
FROM customer AS c
JOIN clinic_sales AS cs
    ON c.uid = cs.uid
WHERE strftime('%Y', cs.datetime) = '2021'
GROUP BY c.uid, c.name
ORDER BY total_value DESC, c.uid
LIMIT 10;

-- 3) Monthly revenue, expense, profit/loss status for a given year.
WITH revenue_by_month AS (
    SELECT
        strftime('%Y-%m', datetime) AS month_key,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%Y-%m', datetime)
),
expense_by_month AS (
    SELECT
        strftime('%Y-%m', datetime) AS month_key,
        SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%Y-%m', datetime)
),
all_months AS (
    SELECT month_key FROM revenue_by_month
    UNION
    SELECT month_key FROM expense_by_month
)
SELECT
    am.month_key,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) >= 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM all_months AS am
LEFT JOIN revenue_by_month AS r
    ON am.month_key = r.month_key
LEFT JOIN expense_by_month AS e
    ON am.month_key = e.month_key
ORDER BY am.month_key;

-- 4) Most profitable clinic per city for each month.
WITH clinic_revenue AS (
    SELECT
        cs.cid,
        strftime('%Y-%m', cs.datetime) AS month_key,
        SUM(cs.amount) AS revenue
    FROM clinic_sales AS cs
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY cs.cid, strftime('%Y-%m', cs.datetime)
),
clinic_expense AS (
    SELECT
        e.cid,
        strftime('%Y-%m', e.datetime) AS month_key,
        SUM(e.amount) AS expense
    FROM expenses AS e
    WHERE strftime('%Y', e.datetime) = '2021'
    GROUP BY e.cid, strftime('%Y-%m', e.datetime)
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        cl.state,
        m.month_key,
        COALESCE(r.revenue, 0) AS revenue,
        COALESCE(x.expense, 0) AS expense,
        COALESCE(r.revenue, 0) - COALESCE(x.expense, 0) AS profit
    FROM clinics AS cl
    CROSS JOIN (SELECT DISTINCT month_key FROM clinic_revenue UNION SELECT DISTINCT month_key FROM clinic_expense) AS m
    LEFT JOIN clinic_revenue AS r
        ON cl.cid = r.cid AND m.month_key = r.month_key
    LEFT JOIN clinic_expense AS x
        ON cl.cid = x.cid AND m.month_key = x.month_key
)
SELECT
    month_key,
    city,
    cid,
    clinic_name,
    profit
FROM (
    SELECT
        cp.*,
        ROW_NUMBER() OVER (
            PARTITION BY month_key, city
            ORDER BY profit DESC, cid
        ) AS rn
    FROM clinic_profit AS cp
)
WHERE rn = 1
ORDER BY month_key, city;

-- 5) Second least profitable clinic for each state and month.
WITH clinic_revenue AS (
    SELECT
        cs.cid,
        strftime('%Y-%m', cs.datetime) AS month_key,
        SUM(cs.amount) AS revenue
    FROM clinic_sales AS cs
    WHERE strftime('%Y', cs.datetime) = '2021'
    GROUP BY cs.cid, strftime('%Y-%m', cs.datetime)
),
clinic_expense AS (
    SELECT
        e.cid,
        strftime('%Y-%m', e.datetime) AS month_key,
        SUM(e.amount) AS expense
    FROM expenses AS e
    WHERE strftime('%Y', e.datetime) = '2021'
    GROUP BY e.cid, strftime('%Y-%m', e.datetime)
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        cl.state,
        m.month_key,
        COALESCE(r.revenue, 0) AS revenue,
        COALESCE(x.expense, 0) AS expense,
        COALESCE(r.revenue, 0) - COALESCE(x.expense, 0) AS profit
    FROM clinics AS cl
    CROSS JOIN (SELECT DISTINCT month_key FROM clinic_revenue UNION SELECT DISTINCT month_key FROM clinic_expense) AS m
    LEFT JOIN clinic_revenue AS r
        ON cl.cid = r.cid AND m.month_key = r.month_key
    LEFT JOIN clinic_expense AS x
        ON cl.cid = x.cid AND m.month_key = x.month_key
),
ranked_state AS (
    SELECT
        cp.*,
        DENSE_RANK() OVER (
            PARTITION BY month_key, state
            ORDER BY profit ASC
        ) AS profit_rank
    FROM clinic_profit AS cp
)
SELECT
    month_key,
    state,
    cid,
    clinic_name,
    profit
FROM ranked_state
WHERE profit_rank = 2
ORDER BY month_key, state, profit, cid;
