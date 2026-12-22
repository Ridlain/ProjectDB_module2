CREATE SCHEMA star;

-- Измерения
CREATE TABLE dim_date (
  date_sk      integer PRIMARY KEY,          -- 20260613
  full_date    date NOT NULL,
  year         integer NOT NULL,
  quarter      integer NOT NULL,
  month        integer NOT NULL,
  day          integer NOT NULL,
  weekday      integer NOT NULL,
  is_weekend   boolean NOT NULL
);

CREATE TABLE dim_child (
  child_sk      integer PRIMARY KEY,
  child_id      varchar(7) NOT NULL,         -- натуральный ключ из OLTP
  last_name     varchar(40) NOT NULL,
  first_name    varchar(40) NOT NULL,
  middle_name   varchar(40),
  birth_date    date NOT NULL,
  gender        char(1) NOT NULL,
  has_medical_certificate boolean NOT NULL,
  age_group     varchar(10) NOT NULL,
  valid_from    date NOT NULL,               -- для SCD Type 2 (опционально)
  valid_to      date,
  is_current    boolean NOT NULL DEFAULT TRUE
);

CREATE TABLE dim_squad (
  squad_sk      integer PRIMARY KEY,
  squad_id      varchar(5) NOT NULL,
  squad_name    varchar(10) NOT NULL,
  mentor_full_name varchar(120) NOT NULL
);

CREATE TABLE dim_event (
  event_sk      integer PRIMARY KEY,
  event_id      varchar(5) NOT NULL,
  event_type    varchar(20) NOT NULL,        -- 'hike' | 'event'
  event_name    varchar(200) NOT NULL,
  category_name varchar(50),
  location_name varchar(200),
  min_age       integer,
  max_age       integer
);

CREATE TABLE dim_mentor (
  mentor_sk     integer PRIMARY KEY,
  mentor_id     varchar(5) NOT NULL,
  last_name     varchar(40) NOT NULL,
  first_name    varchar(40) NOT NULL,
  phone         varchar(20),
  email         varchar(255)
);

-- Факт-таблица
CREATE TABLE fact_participation (
  participation_id integer PRIMARY KEY,
  child_sk      integer NOT NULL REFERENCES dim_child(child_sk),
  event_sk      integer NOT NULL REFERENCES dim_event(event_sk),
  squad_sk      integer NOT NULL REFERENCES dim_squad(squad_sk),
  mentor_sk     integer REFERENCES dim_mentor(mentor_sk),
  date_sk       integer NOT NULL REFERENCES dim_date(date_sk),
  attendance_flag smallint NOT NULL CHECK (attendance_flag IN (0,1)),
  count_events  smallint NOT NULL DEFAULT 1,
  duration_hours numeric(6,2) NOT NULL
);







