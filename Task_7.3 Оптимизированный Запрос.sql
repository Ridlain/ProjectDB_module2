EXPLAIN (ANALYZE, BUFFERS)
WITH LastApplications AS (
    SELECT DISTINCT ON (child_id)
           child_id, status_id, created_at
    FROM event_application
    ORDER BY child_id, created_at DESC
)
SELECT
    u.last_name || ' ' || u.first_name AS parent_name,
    u.phone AS parent_phone,
    c.last_name || ' ' || c.first_name AS child_name,
    s.name AS squad_name,
    m_user.last_name || ' ' || m_user.first_name AS mentor_name,
    ea.created_at AS last_application_date,
    st.name AS last_application_status
FROM "user" u
INNER JOIN child c ON c.user_id = u.id
INNER JOIN squad s ON s.id = c.squad_id
INNER JOIN mentor m ON m.id = s.mentor_id
INNER JOIN "user" m_user ON m_user.id = m.user_id
LEFT JOIN LastApplications ea ON ea.child_id = c.id
LEFT JOIN application_status st ON st.id = ea.status_id
ORDER BY u.last_name, c.last_name;