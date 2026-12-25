WITH event_children AS (
  SELECT event_id, COUNT(*) AS children
  FROM child_event_participation
  GROUP BY event_id
)
SELECT u.last_name || ' ' || u.first_name AS mentor_name,
       e.name AS event_name,
       e.start_datetime,
       COALESCE(ec.children, 0) AS children,
       ROW_NUMBER() OVER (
         PARTITION BY mp.mentor_id
         ORDER BY e.start_datetime, e.id
       ) AS event_no,
       SUM(COALESCE(ec.children, 0)) OVER (
         PARTITION BY mp.mentor_id
         ORDER BY e.start_datetime, e.id
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_children,
       e.start_datetime::date - LAG(e.start_datetime::date) OVER (
         PARTITION BY mp.mentor_id
         ORDER BY e.start_datetime, e.id
       ) AS days_since_prev
FROM mentor_event_participation mp
JOIN mentor m ON m.id = mp.mentor_id
JOIN "user" u ON u.id = m.user_id
JOIN event e ON e.id = mp.event_id
LEFT JOIN event_children ec ON ec.event_id = e.id
ORDER BY mp.mentor_id, event_no;