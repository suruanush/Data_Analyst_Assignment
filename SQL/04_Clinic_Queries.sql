-- 1. Revenue per channel
SELECT sales_channel, 
       SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;


-- 2. Top 10 customers
SELECT uid, 
       SUM(amount) AS total
FROM clinic_sales
GROUP BY uid
ORDER BY total DESC
LIMIT 10;


-- 3. Monthly revenue, expense, profit
WITH revenue AS (
    SELECT strftime('%Y-%m', datetime) AS month,
           SUM(amount) AS rev
    FROM clinic_sales
    GROUP BY month
),
expense AS (
    SELECT strftime('%Y-%m', datetime) AS month,
           SUM(amount) AS exp
    FROM expenses
    GROUP BY month
)
SELECT r.month,
       r.rev,
       IFNULL(e.exp, 0) AS expense,
       (r.rev - IFNULL(e.exp, 0)) AS profit
FROM revenue r
LEFT JOIN expense e 
ON r.month = e.month;


-- 4. Most profitable clinic per city
SELECT *
FROM (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.city, cs.cid
) AS sub
ORDER BY profit DESC;


-- 5. Second least profitable clinic per state
WITH clinic_profit AS (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.state, cs.cid
)
SELECT *
FROM clinic_profit cp1
WHERE (
    SELECT COUNT(DISTINCT profit)
    FROM clinic_profit cp2
    WHERE cp2.state = cp1.state
      AND cp2.profit < cp1.profit
) = 1;