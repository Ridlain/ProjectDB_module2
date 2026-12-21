SELECT ch.id AS child_id,
       ch.last_name || ' ' || ch.first_name AS child_name,
       p.last_name || ' ' || p.first_name AS parent_name,
       p.phone AS parent_phone,
       s.name AS squad_name,
       mu.last_name || ' ' || mu.first_name AS mentor_name,
       COALESCE(st.name, 'Нет заявки') AS application_status,
       sa.approved_at
FROM child ch
INNER JOIN "user" p ON p.id = ch.user_id
INNER JOIN squad s ON s.id = ch.squad_id
INNER JOIN mentor m ON m.id = s.mentor_id
INNER JOIN "user" mu ON mu.id = m.user_id
LEFT JOIN squad_application sa ON sa.child_id = ch.id AND sa.squad_id = ch.squad_id
LEFT JOIN application_status st ON st.id = sa.status_id
ORDER BY s.name, ch.last_name, ch.first_name;