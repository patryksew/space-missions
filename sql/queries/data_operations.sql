-- File: data_operations.sql
-- Purpose: Simple examples of INSERT, UPDATE, and DELETE for the "space_missions" project
-- Note: Values are inserted using subqueries to ensure they do not conflict with existing IDs.

-- ============================================================
-- INSERTING DATA
-- ============================================================

-- 1. Insert a new country
INSERT INTO country (name, iso_code)
VALUES ('Test Norway', 'TNO');

-- 2. Insert a new celestial body
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Test Pluto', (
    SELECT id
    FROM celestial_body
    WHERE name = 'Sun'
                      ));

-- 3. Insert a new spaceship model
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Test Orion', 6, 150);

-- 4. Insert new research equipment
INSERT INTO equipment (name, mass_kg)
VALUES ('Test Telescope', 50);

-- 5. Insert a new specialization
INSERT INTO specialization (name)
VALUES ('Test Astrophysics');

-- 6. Link specialization to equipment
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES ((
            SELECT id
            FROM specialization
            WHERE name = 'Test Astrophysics'
        ),
        (
            SELECT id
            FROM equipment
            WHERE name = 'Test Telescope'
        ));

-- 7. Insert a new university
INSERT INTO university (name, country_id)
VALUES ('Test Space University', (
    SELECT id
    FROM country
    WHERE name = 'Test Norway'
                                 ));

-- 8. Insert a new scientist
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Alice',
        'Test',
        (
            SELECT id
            FROM specialization
            WHERE name = 'Test Astrophysics'
        ),
        (
            SELECT id
            FROM university
            WHERE name = 'Test Space University'
        ));

-- 9. Insert a new tourist
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('John', 'Test', (
    SELECT id
    FROM country
    WHERE name = 'Test Norway'
                        ));

-- 10. Insert a new mission
INSERT INTO mission
(start_date, end_date, destination_id, spaceship_model_id, realizing_country_id, revenue_per_tourist, grant_amount,
 cost)
VALUES ('2027-03-01',
        '2027-03-20',
        (
            SELECT id
            FROM celestial_body
            WHERE name = 'Test Pluto'
        ),
        (
            SELECT id
            FROM spaceship_model
            WHERE model_name = 'Test Orion'
        ),
        (
            SELECT id
            FROM country
            WHERE name = 'Test Norway'
        ),
        12000.00,
        250000.00,
        400000.00);

-- 11. Add a scientist to the waitlist / passenger list
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES ((
            SELECT id
            FROM scientist
            WHERE last_name = 'Test' AND first_name = 'Alice'
        ),
        (
            SELECT id
            FROM celestial_body
            WHERE name = 'Test Pluto'
        ),
        '2027-02-01 08:00:00',
        (
            SELECT id
            FROM mission
            WHERE realizing_country_id = (
                SELECT id
                FROM country
                WHERE name = 'Test Norway'
                                         )
        ));

-- 12. Add a tourist to the waitlist / passenger list
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES ((
            SELECT id
            FROM tourist
            WHERE last_name = 'Test' AND first_name = 'John'
        ),
        (
            SELECT id
            FROM celestial_body
            WHERE name = 'Test Pluto'
        ),
        '2027-02-02 09:30:00',
        (
            SELECT id
            FROM mission
            WHERE realizing_country_id = (
                SELECT id
                FROM country
                WHERE name = 'Test Norway'
                                         )
        ));

-- ============================================================
-- MODIFYING DATA
-- ============================================================

-- Important: always use WHERE to not change all records.

-- 1. Change number of passenger seats in spaceship model
UPDATE spaceship_model
SET passenger_seats = 7
WHERE model_name = 'Test Orion';

-- 2. Change cost and grant for mission
UPDATE mission
SET cost         = 420000.00,
    grant_amount = 260000.00
WHERE realizing_country_id = (
    SELECT id
    FROM country
    WHERE name = 'Test Norway'
                             );

-- 3. Change tourist last name
UPDATE tourist
SET last_name = 'Kowal'
WHERE first_name = 'John'
  AND last_name = 'Test';

-- 4. Change entry date on scientist waitlist
UPDATE scientist_waitlist
SET waitlist_date = '2027-02-01 10:00:00'
WHERE scientist_id = (
    SELECT id
    FROM scientist
    WHERE last_name = 'Test' AND first_name = 'Alice'
                     );

-- ============================================================
-- DELETING DATA
-- ============================================================

-- Execute deletions in reverse order of dependencies

-- 1. Delete tourist waitlist entry
DELETE
FROM tourist_waitlist
WHERE tourist_id = (
    SELECT id
    FROM tourist
    WHERE first_name = 'John' AND last_name = 'Kowal'
                   );

-- 2. Delete scientist waitlist entry
DELETE
FROM scientist_waitlist
WHERE scientist_id = (
    SELECT id
    FROM scientist
    WHERE last_name = 'Test' AND first_name = 'Alice'
                     );

-- 3. Delete mission
DELETE
FROM mission
WHERE realizing_country_id = (
    SELECT id
    FROM country
    WHERE name = 'Test Norway'
                             );

-- 4. Delete scientist
DELETE
FROM scientist
WHERE last_name = 'Test'
  AND first_name = 'Alice';

-- 5. Delete tourist
DELETE
FROM tourist
WHERE first_name = 'John'
  AND last_name = 'Kowal';

-- 6. Delete specialization to equipment link
DELETE
FROM specialization_equipment
WHERE specialization_id = (
    SELECT id
    FROM specialization
    WHERE name = 'Test Astrophysics'
                          )
  AND equipment_id = (
    SELECT id
    FROM equipment
    WHERE name = 'Test Telescope'
                     );

-- 7. Delete university
DELETE
FROM university
WHERE name = 'Test Space University';

-- 8. Delete specialization
DELETE
FROM specialization
WHERE name = 'Test Astrophysics';

-- 9. Delete equipment
DELETE
FROM equipment
WHERE name = 'Test Telescope';

-- 10. Delete spaceship model
DELETE
FROM spaceship_model
WHERE model_name = 'Test Orion';

-- 11. Delete celestial body
DELETE
FROM celestial_body
WHERE name = 'Test Pluto';

-- 12. Delete country
DELETE
FROM country
WHERE name = 'Test Norway';
