SELECT user_id, room_no
FROM (
    SELECT user_id,
           room_no,
           booking_date,
           ROW_NUMBER() OVER (
               PARTITION BY user_id
               ORDER BY booking_date DESC
           ) AS rn
    FROM bookings
) t
WHERE rn = 1;

SELECT
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i
ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
AND MONTH(bc.bill_date) = 11
GROUP BY bc.booking_id;

SELECT
    bill_id,
    SUM(item_quantity * item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i
ON bc.item_id = i.item_id
WHERE YEAR(bill_date)=2021
AND MONTH(bill_date)=10
GROUP BY bill_id
HAVING SUM(item_quantity * item_rate) > 1000;