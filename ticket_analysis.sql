USE TicketsDB;
SELECT COUNT(*) FROM tickets;
SELECT COUNT(DISTINCT Ticket_ID) FROM tickets;
WITH d AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY Ticket_ID ORDER BY (SELECT NULL)) AS rn
  FROM tickets
)
DELETE FROM d WHERE rn > 1;
SELECT COUNT(*) FROM tickets;
SELECT * FROM tickets WHERE Ticket_ID IS NULL;
DELETE FROM tickets WHERE Ticket_ID IS NULL;
SELECT COUNT(*) FROM tickets;

SELECT DISTINCT Channel FROM tickets;
SELECT COUNT(*) FROM tickets;

SELECT Request_Category, COUNT(*) AS total
FROM tickets
GROUP BY Request_Category
ORDER BY total DESC;


SELECT Channel,
       COUNT(*) AS total,
       CAST(100.0 * COUNT(*) / (SELECT COUNT(*) FROM tickets) AS DECIMAL(5,1)) AS pct
FROM tickets
GROUP BY Channel
ORDER BY total DESC;


SELECT Weekday, COUNT(*) AS total
FROM tickets
GROUP BY Weekday
ORDER BY total DESC;

SELECT MONTH(Date_Created) AS month_num,
       COUNT(*) AS total
FROM tickets
GROUP BY MONTH(Date_Created)
ORDER BY month_num;

SELECT Request_Category,
       CAST(AVG(CAST(DATEDIFF(day, Date_Created, Date_Resolved) AS DECIMAL(6,2))) AS DECIMAL(6,1)) AS avg_days
FROM tickets
WHERE Date_Resolved IS NOT NULL
GROUP BY Request_Category
ORDER BY avg_days DESC;