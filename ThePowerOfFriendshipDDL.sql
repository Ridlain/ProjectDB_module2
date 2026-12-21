-- DROP SCHEMA "ThePowerOfFriendship";

CREATE SCHEMA "ThePowerOfFriendship" AUTHORIZATION pg_database_owner;
-- "ThePowerOfFriendship".application_status определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".application_status;

CREATE TABLE "ThePowerOfFriendship".application_status (
	id bpchar(1) NOT NULL,
	"name" varchar(30) NOT NULL,
	CONSTRAINT application_status_id_not_null NOT NULL id,
	CONSTRAINT application_status_name_not_null NOT NULL name,
	CONSTRAINT application_status_pkey PRIMARY KEY (id)
);


-- "ThePowerOfFriendship".event_category определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".event_category;

CREATE TABLE "ThePowerOfFriendship".event_category (
	id varchar(3) NOT NULL,
	"name" varchar(50) NOT NULL,
	CONSTRAINT categories_id_not_null NOT NULL id,
	CONSTRAINT categories_name_not_null NOT NULL name,
	CONSTRAINT categories_pkey PRIMARY KEY (id)
);


-- "ThePowerOfFriendship".gender определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".gender;

CREATE TABLE "ThePowerOfFriendship".gender (
	id bpchar(1) NOT NULL,
	"name" bpchar(1) NOT NULL,
	CONSTRAINT gender_id_not_null NOT NULL id,
	CONSTRAINT gender_name_check CHECK ((name = ANY (ARRAY['М'::bpchar, 'Ж'::bpchar]))),
	CONSTRAINT gender_name_not_null NOT NULL name,
	CONSTRAINT gender_pkey PRIMARY KEY (id)
);


-- "ThePowerOfFriendship"."location" определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship"."location";

CREATE TABLE "ThePowerOfFriendship"."location" (
	id varchar(5) NOT NULL,
	"name" varchar(200) NOT NULL,
	latitude varchar(10) NOT NULL,
	longitude varchar(10) NOT NULL,
	CONSTRAINT location_id_not_null NOT NULL id,
	CONSTRAINT location_latitude_not_null NOT NULL latitude,
	CONSTRAINT location_longitude_not_null NOT NULL longitude,
	CONSTRAINT location_name_not_null NOT NULL name,
	CONSTRAINT location_pkey PRIMARY KEY (id)
);


-- "ThePowerOfFriendship"."user" определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship"."user";

CREATE TABLE "ThePowerOfFriendship"."user" (
	id varchar(7) NOT NULL,
	last_name varchar(40) NOT NULL,
	first_name varchar(40) NOT NULL,
	middle_name varchar(40) NULL,
	phone varchar(20) NOT NULL,
	email varchar(255) NOT NULL,
	extra_phone varchar(20) NOT NULL,
	consent_to_pd bool DEFAULT false NOT NULL,
	CONSTRAINT user_consent_to_pd_not_null NOT NULL consent_to_pd,
	CONSTRAINT user_email_key UNIQUE (email),
	CONSTRAINT user_email_not_null NOT NULL email,
	CONSTRAINT user_extra_phone_not_null NOT NULL extra_phone,
	CONSTRAINT user_first_name_not_null NOT NULL first_name,
	CONSTRAINT user_id_not_null NOT NULL id,
	CONSTRAINT user_last_name_not_null NOT NULL last_name,
	CONSTRAINT user_phone_key UNIQUE (phone),
	CONSTRAINT user_phone_not_null NOT NULL phone,
	CONSTRAINT user_pkey PRIMARY KEY (id)
);


-- "ThePowerOfFriendship".administrator определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".administrator;

CREATE TABLE "ThePowerOfFriendship".administrator (
	id varchar(5) NOT NULL,
	user_id varchar(7) NOT NULL,
	CONSTRAINT administrator_id_not_null NOT NULL id,
	CONSTRAINT administrator_pkey PRIMARY KEY (id),
	CONSTRAINT administrator_user_id_key UNIQUE (user_id),
	CONSTRAINT administrator_user_id_not_null NOT NULL user_id,
	CONSTRAINT administrator_user_id_fkey FOREIGN KEY (user_id) REFERENCES "ThePowerOfFriendship"."user"(id) ON DELETE CASCADE
);


-- "ThePowerOfFriendship"."event" определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship"."event";

CREATE TABLE "ThePowerOfFriendship"."event" (
	id varchar(5) NOT NULL,
	"name" varchar(200) NOT NULL,
	category_id varchar(3) NOT NULL,
	location_id varchar(5) NOT NULL,
	min_age int4 NOT NULL,
	max_age int4 NOT NULL,
	start_datetime timestamp NOT NULL,
	end_datetime timestamp NOT NULL,
	CONSTRAINT event_category_id_not_null NOT NULL category_id,
	CONSTRAINT event_check CHECK (((max_age >= min_age) AND (max_age <= 99))),
	CONSTRAINT event_check1 CHECK ((end_datetime > start_datetime)),
	CONSTRAINT event_end_datetime_not_null NOT NULL end_datetime,
	CONSTRAINT event_id_not_null NOT NULL id,
	CONSTRAINT event_location_id_not_null NOT NULL location_id,
	CONSTRAINT event_max_age_not_null NOT NULL max_age,
	CONSTRAINT event_min_age_check CHECK (((min_age >= 0) AND (min_age <= 99))),
	CONSTRAINT event_min_age_not_null NOT NULL min_age,
	CONSTRAINT event_name_not_null NOT NULL name,
	CONSTRAINT event_pkey PRIMARY KEY (id),
	CONSTRAINT event_start_datetime_check CHECK ((start_datetime >= CURRENT_DATE)),
	CONSTRAINT event_start_datetime_not_null NOT NULL start_datetime,
	CONSTRAINT event_category_id_fkey FOREIGN KEY (category_id) REFERENCES "ThePowerOfFriendship".event_category(id) ON DELETE RESTRICT,
	CONSTRAINT event_location_id_fkey FOREIGN KEY (location_id) REFERENCES "ThePowerOfFriendship"."location"(id) ON DELETE RESTRICT
);


-- "ThePowerOfFriendship".mentor определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".mentor;

CREATE TABLE "ThePowerOfFriendship".mentor (
	id varchar(5) NOT NULL,
	user_id varchar(7) NOT NULL,
	CONSTRAINT mentor_id_not_null NOT NULL id,
	CONSTRAINT mentor_pkey PRIMARY KEY (id),
	CONSTRAINT mentor_user_id_key UNIQUE (user_id),
	CONSTRAINT mentor_user_id_not_null NOT NULL user_id,
	CONSTRAINT mentor_user_id_fkey FOREIGN KEY (user_id) REFERENCES "ThePowerOfFriendship"."user"(id) ON DELETE CASCADE
);


-- "ThePowerOfFriendship".mentor_event_participation определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".mentor_event_participation;

CREATE TABLE "ThePowerOfFriendship".mentor_event_participation (
	event_id varchar(5) NOT NULL,
	mentor_id varchar(5) NOT NULL,
	CONSTRAINT mentor_event_participation_event_id_not_null NOT NULL event_id,
	CONSTRAINT mentor_event_participation_mentor_id_not_null NOT NULL mentor_id,
	CONSTRAINT mentor_event_participation_pkey PRIMARY KEY (event_id, mentor_id),
	CONSTRAINT mentor_event_participation_event_id_fkey FOREIGN KEY (event_id) REFERENCES "ThePowerOfFriendship"."event"(id) ON DELETE CASCADE,
	CONSTRAINT mentor_event_participation_mentor_id_fkey FOREIGN KEY (mentor_id) REFERENCES "ThePowerOfFriendship".mentor(id) ON DELETE CASCADE
);


-- "ThePowerOfFriendship".squad определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".squad;

CREATE TABLE "ThePowerOfFriendship".squad (
	id varchar(5) NOT NULL,
	"name" varchar(10) NOT NULL,
	mentor_id varchar(5) NOT NULL,
	CONSTRAINT squad_id_not_null NOT NULL id,
	CONSTRAINT squad_mentor_id_not_null NOT NULL mentor_id,
	CONSTRAINT squad_name_not_null NOT NULL name,
	CONSTRAINT squad_pkey PRIMARY KEY (id),
	CONSTRAINT squad_mentor_id_fkey FOREIGN KEY (mentor_id) REFERENCES "ThePowerOfFriendship".mentor(id) ON DELETE RESTRICT
);


-- "ThePowerOfFriendship".child определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".child;

CREATE TABLE "ThePowerOfFriendship".child (
	id varchar(7) NOT NULL,
	user_id varchar(7) NOT NULL,
	last_name varchar(40) NOT NULL,
	first_name varchar(40) NOT NULL,
	middle_name varchar(40) NULL,
	birth_date date NOT NULL,
	gender_id bpchar(1) NOT NULL,
	birth_certificate_number varchar(30) NOT NULL,
	oms_policy_number varchar(30) NOT NULL,
	has_medical_certificate bool DEFAULT false NOT NULL,
	squad_id varchar(5) NOT NULL,
	CONSTRAINT child_birth_certificate_number_not_null NOT NULL birth_certificate_number,
	CONSTRAINT child_birth_date_check CHECK (((birth_date >= '2000-01-01'::date) AND (birth_date <= CURRENT_DATE))),
	CONSTRAINT child_birth_date_not_null NOT NULL birth_date,
	CONSTRAINT child_first_name_not_null NOT NULL first_name,
	CONSTRAINT child_gender_id_not_null NOT NULL gender_id,
	CONSTRAINT child_has_medical_certificate_not_null NOT NULL has_medical_certificate,
	CONSTRAINT child_id_not_null NOT NULL id,
	CONSTRAINT child_last_name_not_null NOT NULL last_name,
	CONSTRAINT child_oms_policy_number_not_null NOT NULL oms_policy_number,
	CONSTRAINT child_pkey PRIMARY KEY (id),
	CONSTRAINT child_squad_id_not_null NOT NULL squad_id,
	CONSTRAINT child_user_id_not_null NOT NULL user_id,
	CONSTRAINT child_gender_id_fkey FOREIGN KEY (gender_id) REFERENCES "ThePowerOfFriendship".gender(id) ON DELETE RESTRICT,
	CONSTRAINT child_squad_id_fkey FOREIGN KEY (squad_id) REFERENCES "ThePowerOfFriendship".squad(id) ON DELETE RESTRICT,
	CONSTRAINT child_user_fk FOREIGN KEY (user_id) REFERENCES "ThePowerOfFriendship"."user"(id)
);


-- "ThePowerOfFriendship".child_event_participation определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".child_event_participation;

CREATE TABLE "ThePowerOfFriendship".child_event_participation (
	event_id varchar(5) NOT NULL,
	child_id varchar(7) NOT NULL,
	CONSTRAINT child_event_participation_child_id_not_null NOT NULL child_id,
	CONSTRAINT child_event_participation_event_id_not_null NOT NULL event_id,
	CONSTRAINT child_event_participation_pkey PRIMARY KEY (event_id, child_id),
	CONSTRAINT child_event_participation_child_id_fkey FOREIGN KEY (child_id) REFERENCES "ThePowerOfFriendship".child(id) ON DELETE CASCADE,
	CONSTRAINT child_event_participation_event_id_fkey FOREIGN KEY (event_id) REFERENCES "ThePowerOfFriendship"."event"(id) ON DELETE CASCADE
);


-- "ThePowerOfFriendship".event_application определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".event_application;

CREATE TABLE "ThePowerOfFriendship".event_application (
	id varchar(5) NOT NULL,
	child_id varchar(7) NOT NULL,
	event_id varchar(5) NOT NULL,
	status_id bpchar(1) NOT NULL,
	created_at date NOT NULL,
	approved_at date NULL,
	CONSTRAINT event_application_check CHECK (((approved_at IS NULL) OR ((approved_at >= created_at) AND (approved_at <= CURRENT_DATE)))),
	CONSTRAINT event_application_child_id_not_null NOT NULL child_id,
	CONSTRAINT event_application_created_at_check CHECK (((created_at >= '2000-01-01'::date) AND (created_at <= CURRENT_DATE))),
	CONSTRAINT event_application_created_at_not_null NOT NULL created_at,
	CONSTRAINT event_application_event_id_not_null NOT NULL event_id,
	CONSTRAINT event_application_id_not_null NOT NULL id,
	CONSTRAINT event_application_pkey PRIMARY KEY (id),
	CONSTRAINT event_application_status_id_not_null NOT NULL status_id,
	CONSTRAINT event_application_child_id_fkey FOREIGN KEY (child_id) REFERENCES "ThePowerOfFriendship".child(id) ON DELETE CASCADE,
	CONSTRAINT event_application_event_id_fkey FOREIGN KEY (event_id) REFERENCES "ThePowerOfFriendship"."event"(id) ON DELETE CASCADE,
	CONSTRAINT event_application_status_id_fkey FOREIGN KEY (status_id) REFERENCES "ThePowerOfFriendship".application_status(id) ON DELETE RESTRICT
);


-- "ThePowerOfFriendship".hike определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".hike;

CREATE TABLE "ThePowerOfFriendship".hike (
	id varchar(5) NOT NULL,
	squad_id varchar(5) NOT NULL,
	location_id varchar(5) NOT NULL,
	start_datetime timestamp NOT NULL,
	end_datetime timestamp NOT NULL,
	CONSTRAINT hike_check CHECK ((end_datetime > start_datetime)),
	CONSTRAINT hike_end_datetime_not_null NOT NULL end_datetime,
	CONSTRAINT hike_id_not_null NOT NULL id,
	CONSTRAINT hike_location_id_not_null NOT NULL location_id,
	CONSTRAINT hike_pkey PRIMARY KEY (id),
	CONSTRAINT hike_squad_id_not_null NOT NULL squad_id,
	CONSTRAINT hike_start_datetime_check CHECK ((start_datetime >= CURRENT_DATE)),
	CONSTRAINT hike_start_datetime_not_null NOT NULL start_datetime,
	CONSTRAINT hike_location_id_fkey FOREIGN KEY (location_id) REFERENCES "ThePowerOfFriendship"."location"(id) ON DELETE RESTRICT,
	CONSTRAINT hike_squad_id_fkey FOREIGN KEY (squad_id) REFERENCES "ThePowerOfFriendship".squad(id) ON DELETE CASCADE
);


-- "ThePowerOfFriendship".squad_application определение

-- Drop table

-- DROP TABLE "ThePowerOfFriendship".squad_application;

CREATE TABLE "ThePowerOfFriendship".squad_application (
	id varchar(5) NOT NULL,
	child_id varchar(7) NOT NULL,
	squad_id varchar(5) NOT NULL,
	status_id bpchar(1) NOT NULL,
	created_at date NOT NULL,
	approved_at date NULL,
	CONSTRAINT squad_application_check CHECK (((approved_at IS NULL) OR ((approved_at >= created_at) AND (approved_at <= CURRENT_DATE)))),
	CONSTRAINT squad_application_child_id_not_null NOT NULL child_id,
	CONSTRAINT squad_application_created_at_check CHECK (((created_at >= '2000-01-01'::date) AND (created_at <= CURRENT_DATE))),
	CONSTRAINT squad_application_created_at_not_null NOT NULL created_at,
	CONSTRAINT squad_application_id_not_null NOT NULL id,
	CONSTRAINT squad_application_pkey PRIMARY KEY (id),
	CONSTRAINT squad_application_squad_id_not_null NOT NULL squad_id,
	CONSTRAINT squad_application_status_id_not_null NOT NULL status_id,
	CONSTRAINT squad_application_child_id_fkey FOREIGN KEY (child_id) REFERENCES "ThePowerOfFriendship".child(id) ON DELETE CASCADE,
	CONSTRAINT squad_application_squad_id_fkey FOREIGN KEY (squad_id) REFERENCES "ThePowerOfFriendship".squad(id) ON DELETE CASCADE,
	CONSTRAINT squad_application_status_id_fkey FOREIGN KEY (status_id) REFERENCES "ThePowerOfFriendship".application_status(id) ON DELETE RESTRICT
);