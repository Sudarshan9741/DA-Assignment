-- Hotel Management System Queries (SQLite compatible)

-- 1) For every user, get the user_id and last booked room_no.
WITH ranked_bookings AS (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY b.user_id
            ORDER BY datetime(b.booking_date) DESC, b.booking_id DESC
        ) AS rn
    FROM bookings AS b
)
SELECT
    u.user_id,
    u.name,
    rb.room_no AS last_booked_room_no,
    rb.booking_date AS last_booking_date
FROM users AS u
LEFT JOIN ranked_bookings AS rb
    ON u.user_id = rb.user_id
   AND rb.rn = 1
ORDER BY u.user_id;

-- 2) booking_id and total billing amount of every booking created in November 2021.
SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings AS b
JOIN booking_commercials AS bc
    ON b.booking_id = bc.booking_id
JOIN items AS i
    ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id
ORDER BY b.booking_id;

-- 3) bill_id and bill amount of all bills raised in October 2021 having bill amount > 1000.
SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials AS bc
JOIN items AS i
    ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bc.bill_id;

-- 4) Most ordered and least ordered item for each month of 2021.
WITH monthly_item_totals AS (
    SELECT
        strftime('%Y-%m', bc.bill_date) AS month_key,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials AS bc
    JOIN items AS i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY strftime('%Y-%m', bc.bill_date), i.item_name
),
ranked_items AS (
    SELECT
        month_key,
        item_name,
        total_quantity,
        DENSE_RANK() OVER (PARTITION BY month_key ORDER BY total_quantity DESC) AS most_rank,
        DENSE_RANK() OVER (PARTITION BY month_key ORDER BY total_quantity ASC) AS least_rank
    FROM monthly_item_totals
)
SELECT
    month_key,
    'Most Ordered' AS item_type,
    item_name,
    total_quantity
FROM ranked_items
WHERE most_rank = 1
UNION ALL
SELECT
    month_key,
    'Least Ordered' AS item_type,
    item_name,
    total_quantity
FROM ranked_items
WHERE least_rank = 1
ORDER BY month_key, item_type, item_name;

-- 5) Customers with the second highest bill value for each month of 2021.
WITH bill_totals AS (
    SELECT
        bc.bill_id,
        b.user_id,
        u.name,
        strftime('%Y-%m', bc.bill_date) AS month_key,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials AS bc
    JOIN bookings AS b
        ON bc.booking_id = b.booking_id
    JOIN users AS u
        ON b.user_id = u.user_id
    JOIN items AS i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY bc.bill_id, b.user_id, u.name, strftime('%Y-%m', bc.bill_date)
),
ranked_bills AS (
    SELECT
        bill_id,
        user_id,
        name,
        month_key,
        bill_amount,
        DENSE_RANK() OVER (PARTITION BY month_key ORDER BY bill_amount DESC) AS bill_rank
    FROM bill_totals
)
SELECT
    month_key,
    bill_id,
    user_id,
    name,
    bill_amount
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY month_key, bill_amount DESC, bill_id;
