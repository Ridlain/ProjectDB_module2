-- dim_date: генерируем календарь на нужный период
INSERT INTO star.dim_date
SELECT
  TO_CHAR(d, 'YYYYMMDD')::integer,
  d,
  EXTRACT(YEAR  FROM d)::integer,
  EXTRACT(QUARTER FROM d)::integer,
  EXTRACT(MONTH FROM d)::integer,
  EXTRACT(DAY   FROM d)::integer,
  EXTRACT(DOW   FROM d)::integer,
  EXTRACT(DOW   FROM d) IN (0,6)
FROM generate_series('2025-01-01'::date, '2027-12-31'::date, '1 day') AS d;

-- dim_child
INSERT INTO star.dim_child (child_sk, child_id, last_name, first_name, middle_name,
                            birth_date, gender, has_medical_certificate, age_group, valid_from)
SELECT
  ROW_NUMBER() OVER (ORDER BY c.id),
  c.id,
  c.last_name, c.first_name, c.middle_name,
  c.birth_date,
  g.name,
  c.has_medical_certificate,
  CASE
    WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, c.birth_date)) < 10 THEN 'до 10'
    WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, c.birth_date)) < 13 THEN '10-12'
    WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, c.birth_date)) < 15 THEN '13-14'
    ELSE '15+'
  END,
  CURRENT_DATE
FROM child c
JOIN gender g ON g.id = c.gender_id;

-- dim_squad (с денормализацией ФИО наставника)
INSERT INTO star.dim_squad (squad_sk, squad_id, squad_name, mentor_full_name)
SELECT
  ROW_NUMBER() OVER (ORDER BY s.id),
  s.id,
  s.name,
  u.last_name || ' ' || u.first_name || COALESCE(' ' || u.middle_name, '')
FROM squad s
JOIN mentor m ON m.id = s.mentor_id
JOIN "user" u ON u.id = m.user_id;

-- dim_event: объединяем разовые мероприятия и походы в одно измерение
INSERT INTO star.dim_event (event_sk, event_id, event_type, event_name,
                            category_name, location_name, min_age, max_age)
SELECT
  ROW_NUMBER() OVER (ORDER BY e.id),
  e.id,
  'event',
  e.name,
  ec.name,
  l.name,
  e.min_age,
  e.max_age
FROM event e
JOIN event_category ec ON ec.id = e.category_id
JOIN location l ON l.id = e.location_id
UNION ALL
SELECT
  100000 + ROW_NUMBER() OVER (ORDER BY h.id),
  h.id,
  'hike',
  'Поход ' || h.id,
  'Поход выходного дня',
  l.name,
  NULL, NULL
FROM hike h
JOIN location l ON l.id = h.location_id;

-- dim_mentor
INSERT INTO star.dim_mentor (mentor_sk, mentor_id, last_name, first_name, phone, email)
SELECT
  ROW_NUMBER() OVER (ORDER BY m.id),
  m.id, u.last_name, u.first_name, u.phone, u.email
FROM mentor m
JOIN "user" u ON u.id = m.user_id;