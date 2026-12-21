WITH apps AS (
  SELECT event_id,
         COUNT(*) AS applications,
         COUNT(*) FILTER (WHERE status_id = '2') AS approved
  FROM event_application
  GROUP BY event_id
),
kids AS (
  SELECT event_id, COUNT(*) AS children
  FROM child_event_participation
  GROUP BY event_id
),
mentors AS (
  SELECT event_id, COUNT(*) AS mentors
  FROM mentor_event_participation
  GROUP BY event_id
)
SELECT e.name AS event_name,
       c.name AS category,
       COALESCE(a.applications, 0) AS applications,
       COALESCE(a.approved, 0) AS approved,
       ROUND(100.0 * COALESCE(a.approved, 0) / NULLIF(a.applications, 0), 1) AS approval_pct,
       COALESCE(k.children, 0) AS children,
       COALESCE(m.mentors, 0) AS mentors,
       ROUND(COALESCE(k.children, 0)::numeric / NULLIF(m.mentors, 0), 2) AS children_per_mentor
FROM event e
JOIN event_category c ON c.id = e.category_id
LEFT JOIN apps a ON a.event_id = e.id
LEFT JOIN kids k ON k.event_id = e.id
LEFT JOIN mentors m ON m.event_id = e.id
ORDER BY children DESC, applications DESC, e.id
LIMIT 5;