-- SELECT
--     v.customer_id,
--     COUNT(*) AS count_no_trans
-- FROM Visits v
-- LEFT JOIN Transactions t
--     ON v.visit_id = t.visit_id
-- WHERE t.transaction_id IS NULL
-- GROUP BY v.customer_id;



-- select v.customer_id, COUNT(*) as count_no_trans from Visits v left join Transactions t
-- on v.visit_id = t.visit_id
-- where t.transaction_id is null
-- group by v.customer_id;

/* Write your PL/SQL query statement below */
SELECT  customer_id, count(*) AS count_no_trans FROM Visits 
WHERE visit_id NOT IN (SELECT visit_id FROM Transactions ) 
GROUP BY customer_id