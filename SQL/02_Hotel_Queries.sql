-- 1. Last booked room per user
SELECT user_id, room_no
FROM bookings b1
WHERE booking_date = (
    SELECT MAX(booking_date)
    FROM bookings b2
    WHERE b1.user_id = b2.user_id
);

-- 2. Total billing in Nov 2021
SELECT booking_id,
       SUM(i.item_rate * bc.item_quantity) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y-%m', bill_date) = '2021-11'
GROUP BY booking_id;

-- 3. Bills >1000 in Oct 2021
SELECT bill_id,
       SUM(i.item_rate * bc.item_quantity) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y-%m', bill_date) = '2021-10'
GROUP BY bill_id
HAVING bill_amount > 1000;

-- 4. Most & least ordered item per month
WITH item_orders AS (
    SELECT strftime('%Y-%m', bill_date) AS month,
           item_id,
           SUM(item_quantity) AS qty
    FROM booking_commercials
    GROUP BY month, item_id
)
SELECT *
FROM item_orders io
WHERE qty = (SELECT MAX(qty) FROM item_orders WHERE month = io.month)
   OR qty = (SELECT MIN(qty) FROM item_orders WHERE month = io.month);

-- 5. Second highest bill per month
WITH monthly_bills AS (
    SELECT strftime('%Y-%m', bill_date) AS month,
           bill_id,
           SUM(i.item_rate * bc.item_quantity) AS total
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY month, bill_id
)
SELECT *
FROM monthly_bills m1
WHERE (
    SELECT COUNT(DISTINCT total)
    FROM monthly_bills m2
    WHERE m2.month = m1.month
      AND m2.total > m1.total
) = 1;