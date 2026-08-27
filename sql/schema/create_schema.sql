-- Script creating tables for the space_missions project
-- Mass fields (mass, payload) are saved as integers (INT).
-- All keys (PK and FK) have readable names.

-- 1. Countries
CREATE TABLE country
(
    id       SERIAL
        CONSTRAINT PK_country PRIMARY KEY,
    name     VARCHAR(200) NOT NULL,
    iso_code CHAR(3)      NOT NULL UNIQUE
);

-- 2. Celestial bodies (hierarchy: star -> planet/asteroid -> moon)
CREATE TABLE celestial_body
(
    id             SERIAL
        CONSTRAINT PK_celestial_body PRIMARY KEY,
    name           VARCHAR(200) NOT NULL,
    parent_body_id INT,
    CONSTRAINT CK_celestial_body_parent CHECK (parent_body_id IS NULL OR parent_body_id <> id),
    CONSTRAINT FK_celestial_body_parent FOREIGN KEY (parent_body_id) REFERENCES celestial_body (id)
);

-- 3. Spaceship models
CREATE TABLE spaceship_model
(
    id                  SERIAL
        CONSTRAINT PK_spaceship_model PRIMARY KEY,
    model_name          VARCHAR(200) NOT NULL UNIQUE,
    passenger_seats     INT          NOT NULL
        CONSTRAINT CK_spaceship_model_passenger CHECK (passenger_seats > 0),
    payload_capacity_kg INT          NOT NULL
        CONSTRAINT CK_spaceship_model_payload CHECK (payload_capacity_kg > 0)
);

-- 4. Research equipment (information about equipment models)
CREATE TABLE equipment
(
    id      SERIAL
        CONSTRAINT PK_equipment PRIMARY KEY,
    name    VARCHAR(200) NOT NULL UNIQUE,
    mass_kg INT          NOT NULL
        CONSTRAINT CK_equipment_mass CHECK (mass_kg >= 0)
);

-- 5. Scientific specializations
CREATE TABLE specialization
(
    id   SERIAL
        CONSTRAINT PK_specialization PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE
);

-- 6. Linking specialization with required equipment (M:N)
CREATE TABLE specialization_equipment
(
    specialization_id INT NOT NULL,
    equipment_id      INT NOT NULL,
    CONSTRAINT PK_specialization_equipment PRIMARY KEY (specialization_id, equipment_id),
    CONSTRAINT FK_spec_eq_specialization FOREIGN KEY (specialization_id) REFERENCES specialization (id),
    CONSTRAINT FK_spec_eq_equipment FOREIGN KEY (equipment_id) REFERENCES equipment (id)
);

-- 7. Universities
CREATE TABLE university
(
    id         SERIAL
        CONSTRAINT PK_university PRIMARY KEY,
    name       VARCHAR(300) NOT NULL,
    country_id INT          NOT NULL,
    CONSTRAINT FK_university_country FOREIGN KEY (country_id) REFERENCES country (id)
);

-- 8. Scientists
CREATE TABLE scientist
(
    id                SERIAL
        CONSTRAINT PK_scientist PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(150) NOT NULL,
    specialization_id INT          NOT NULL,
    university_id     INT          NOT NULL,
    CONSTRAINT FK_scientist_specialization FOREIGN KEY (specialization_id) REFERENCES specialization (id),
    CONSTRAINT FK_scientist_university FOREIGN KEY (university_id) REFERENCES university (id)
);

-- 9. Tourists
CREATE TABLE tourist
(
    id                     SERIAL
        CONSTRAINT PK_tourist PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(150) NOT NULL,
    nationality_country_id INT          NOT NULL,
    CONSTRAINT FK_tourist_country FOREIGN KEY (nationality_country_id) REFERENCES country (id)
);

-- 10. Space missions
CREATE TABLE mission
(
    id                   SERIAL
        CONSTRAINT PK_mission PRIMARY KEY,
    start_date           DATE           NOT NULL,
    end_date             DATE           NOT NULL,
    destination_id       INT            NOT NULL,
    spaceship_model_id   INT            NOT NULL,
    realizing_country_id INT            NOT NULL,
    revenue_per_tourist  DECIMAL(12, 2) NOT NULL
        CONSTRAINT CK_mission_tourist_revenue CHECK (revenue_per_tourist >= 0),
    grant_amount         DECIMAL(12, 2) NOT NULL
        CONSTRAINT CK_mission_grant_amount CHECK (grant_amount >= 0),
    cost                 DECIMAL(12, 2) NOT NULL
        CONSTRAINT CK_mission_cost CHECK (cost >= 0),
    CONSTRAINT CK_mission_dates CHECK (start_date < end_date),
    CONSTRAINT FK_mission_celestial_body FOREIGN KEY (destination_id) REFERENCES celestial_body (id),
    CONSTRAINT FK_mission_spaceship FOREIGN KEY (spaceship_model_id) REFERENCES spaceship_model (id),
    CONSTRAINT FK_mission_country FOREIGN KEY (realizing_country_id) REFERENCES country (id)
);

-- 11. Waitlist - scientists
CREATE TABLE scientist_waitlist
(
    id             SERIAL
        CONSTRAINT PK_scientist_waitlist PRIMARY KEY,
    scientist_id   INT       NOT NULL,
    destination_id INT       NOT NULL,
    waitlist_date  TIMESTAMP NOT NULL,
    mission_id     INT,
    CONSTRAINT FK_scientist_waitlist_scientist FOREIGN KEY (scientist_id) REFERENCES scientist (id),
    CONSTRAINT FK_scientist_waitlist_target FOREIGN KEY (destination_id) REFERENCES celestial_body (id),
    CONSTRAINT FK_scientist_waitlist_mission FOREIGN KEY (mission_id) REFERENCES mission (id)
);

-- 12. Waitlist - tourists
CREATE TABLE tourist_waitlist
(
    id             SERIAL
        CONSTRAINT PK_tourist_waitlist PRIMARY KEY,
    tourist_id     INT       NOT NULL,
    destination_id INT       NOT NULL,
    waitlist_date  TIMESTAMP NOT NULL,
    mission_id     INT,
    CONSTRAINT FK_tourist_waitlist_tourist FOREIGN KEY (tourist_id) REFERENCES tourist (id),
    CONSTRAINT FK_tourist_waitlist_target FOREIGN KEY (destination_id) REFERENCES celestial_body (id),
    CONSTRAINT FK_tourist_waitlist_mission FOREIGN KEY (mission_id) REFERENCES mission (id)
);

-- 13. Conflicts between countries (symmetric, saved only with a < b)
CREATE TABLE country_conflict
(
    country_a_id INT NOT NULL,
    country_b_id INT NOT NULL,
    CONSTRAINT PK_country_conflict PRIMARY KEY (country_a_id, country_b_id),
    CONSTRAINT CK_country_conflict_order CHECK (country_a_id < country_b_id),
    CONSTRAINT FK_country_conflict_a FOREIGN KEY (country_a_id) REFERENCES country (id),
    CONSTRAINT FK_country_conflict_b FOREIGN KEY (country_b_id) REFERENCES country (id)
);

-- ==========================================
-- 14. Indexes for Foreign Keys
-- ==========================================

CREATE INDEX idx_celestial_body_parent ON celestial_body (parent_body_id);
CREATE INDEX idx_spec_eq_equipment ON specialization_equipment (equipment_id);
CREATE INDEX idx_university_country ON university (country_id);
CREATE INDEX idx_scientist_specialization ON scientist (specialization_id);
CREATE INDEX idx_scientist_university ON scientist (university_id);
CREATE INDEX idx_tourist_nationality ON tourist (nationality_country_id);
CREATE INDEX idx_mission_destination ON mission (destination_id);
CREATE INDEX idx_mission_spaceship ON mission (spaceship_model_id);
CREATE INDEX idx_mission_country ON mission (realizing_country_id);
CREATE INDEX idx_scientist_waitlist_scientist ON scientist_waitlist (scientist_id);
CREATE INDEX idx_scientist_waitlist_destination ON scientist_waitlist (destination_id);
CREATE INDEX idx_scientist_waitlist_mission ON scientist_waitlist (mission_id);
CREATE INDEX idx_scientist_waitlist_pending ON scientist_waitlist (destination_id) WHERE mission_id IS NULL;
CREATE INDEX idx_tourist_waitlist_tourist ON tourist_waitlist (tourist_id);
CREATE INDEX idx_tourist_waitlist_destination ON tourist_waitlist (destination_id);
CREATE INDEX idx_tourist_waitlist_mission ON tourist_waitlist (mission_id);
CREATE INDEX idx_tourist_waitlist_pending ON tourist_waitlist (destination_id) WHERE mission_id IS NULL;
CREATE INDEX idx_country_conflict_b ON country_conflict (country_b_id);
