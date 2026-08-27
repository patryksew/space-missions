\set target_scientist_last_name '\'Adams\''
\set target_scientist_first_name '\'Dominique\''
\set target_tourist_country '\'Poland\''
\set target_specialization '\'Robotics\''

-- File: analytical_queries.sql
-- Purpose: Analytical queries for the "space_missions" project

-- Number of scientists and tourists assigned to each mission
SELECT
    m.id                            AS mission_id,
    c_realizing.name                AS realizing_country,
    cb.name                         AS destination,
    COUNT(DISTINCT sw.scientist_id) AS number_of_scientists,
    COUNT(DISTINCT tw.tourist_id)   AS number_of_tourists
FROM mission m
         LEFT JOIN scientist_waitlist sw ON sw.mission_id = m.id
         LEFT JOIN tourist_waitlist tw ON tw.mission_id = m.id
         LEFT JOIN country c_realizing ON c_realizing.id = m.realizing_country_id
         LEFT JOIN celestial_body cb ON cb.id = m.destination_id
GROUP BY m.id, c_realizing.name, cb.name
ORDER BY m.id;

-- Capacity utilization and percentage occupancy per mission
SELECT
    m.id                                                                                AS mission_id,
    sm.model_name,
    sm.passenger_seats,
    COALESCE(s_count.number_of_scientists, 0) + COALESCE(t_count.number_of_tourists, 0) AS occupied_seats,
    CAST((CAST(COALESCE(s_count.number_of_scientists, 0) + COALESCE(t_count.number_of_tourists, 0) AS NUMERIC(5, 2))
        / sm.passenger_seats) * 100 AS NUMERIC(5, 2))                                   AS occupancy_percentage
FROM mission m
         JOIN spaceship_model sm ON sm.id = m.spaceship_model_id
         LEFT JOIN (
        SELECT mission_id, COUNT(*) AS number_of_scientists
        FROM scientist_waitlist
        WHERE mission_id IS NOT NULL
        GROUP BY mission_id
                   ) AS s_count ON s_count.mission_id = m.id
         LEFT JOIN (
        SELECT mission_id, COUNT(*) AS number_of_tourists
        FROM tourist_waitlist
        WHERE mission_id IS NOT NULL
        GROUP BY mission_id
                   ) AS t_count ON t_count.mission_id = m.id
ORDER BY occupancy_percentage DESC;

-- Estimated mass of research equipment needed on each mission
SELECT
    m.id                         AS mission_id,
    cb.name                      AS destination,
    SUM(COALESCE(eq.mass_kg, 0)) AS estimated_equipment_mass_kg
FROM mission m
         LEFT JOIN scientist_waitlist sw ON sw.mission_id = m.id
         LEFT JOIN scientist s ON s.id = sw.scientist_id
         LEFT JOIN specialization_equipment se ON se.specialization_id = s.specialization_id
         LEFT JOIN equipment eq ON eq.id = se.equipment_id
         LEFT JOIN celestial_body cb ON cb.id = m.destination_id
GROUP BY m.id, cb.name
ORDER BY estimated_equipment_mass_kg DESC;

-- Destinations present in both scientists and tourists waitlists
SELECT DISTINCT cb.name
FROM celestial_body cb
         JOIN scientist_waitlist sw ON sw.destination_id = cb.id
WHERE sw.mission_id IS NOT NULL
INTERSECT
SELECT DISTINCT cb2.name
FROM celestial_body cb2
         JOIN tourist_waitlist tw ON tw.destination_id = cb2.id
WHERE tw.mission_id IS NOT NULL;

-- Countries that realized missions and sent tourists
SELECT DISTINCT c1.name
FROM country c1
         JOIN mission m1 ON m1.realizing_country_id = c1.id
INTERSECT
SELECT DISTINCT c2.name
FROM country c2
         JOIN tourist t ON t.nationality_country_id = c2.id;

-- Detect duplicate ISO country codes
SELECT iso_code, COUNT(*) AS duplicate_count
FROM country
GROUP BY iso_code
HAVING COUNT(*) > 1;

-- Unique passenger list
SELECT last_name, first_name, 'scientist' AS role
FROM scientist
UNION ALL
SELECT last_name, first_name, 'tourist' AS role
FROM tourist
ORDER BY last_name, first_name;

-- Top 3 most expensive missions for each destination
WITH
    mission_rank AS (
        SELECT
            m.id,
            cb.name                                                     AS destination,
            m.cost,
            ROW_NUMBER() OVER (PARTITION BY cb.id ORDER BY m.cost DESC) AS rn
        FROM mission m
                 JOIN celestial_body cb ON cb.id = m.destination_id
                    )
SELECT id AS mission_id, destination, cost
FROM mission_rank
WHERE rn <= 3
ORDER BY destination, cost DESC;

-- Average cost and total profit per realizing country
SELECT
    c.name                                                                                       AS realizing_country,
    COUNT(m.id)                                                                                  AS mission_count,
    AVG(m.cost)                                                                                  AS average_cost,
    SUM(m.grant_amount + (COALESCE(tw_count.tourist_count, 0) * m.revenue_per_tourist) - m.cost) AS total_profit
FROM mission m
         JOIN country c ON c.id = m.realizing_country_id
         LEFT JOIN (
        SELECT mission_id, COUNT(*) AS tourist_count
        FROM tourist_waitlist
        WHERE mission_id IS NOT NULL
        GROUP BY mission_id
                   ) AS tw_count ON tw_count.mission_id = m.id
GROUP BY c.name
HAVING AVG(m.cost) > 100000
ORDER BY total_profit DESC;

-- Number of distinct destinations missions were flown to by country
SELECT
    c.name                           AS realizing_country,
    COUNT(DISTINCT m.destination_id) AS unique_destination_count
FROM mission m
         JOIN country c ON c.id = m.realizing_country_id
GROUP BY c.name
ORDER BY unique_destination_count DESC;

-- Missions that simultaneously had scientists and tourists
SELECT DISTINCT mission_id
FROM scientist_waitlist
WHERE mission_id IS NOT NULL
INTERSECT
SELECT DISTINCT mission_id
FROM tourist_waitlist
WHERE mission_id IS NOT NULL;

-- Countries with a negative overall balance
WITH
    mission_fin AS (
        SELECT
            m.id,
            m.realizing_country_id,
            (m.grant_amount + (COALESCE(tw_count.tourist_count, 0) * m.revenue_per_tourist) - m.cost) AS profit
        FROM mission m
                 LEFT JOIN (
                SELECT mission_id, COUNT(*) AS tourist_count
                FROM tourist_waitlist
                WHERE mission_id IS NOT NULL
                GROUP BY mission_id
                           ) tw_count ON tw_count.mission_id = m.id
                   )
SELECT c.name AS country, SUM(mf.profit) AS total_profit
FROM mission_fin mf
         JOIN country c ON c.id = mf.realizing_country_id
GROUP BY c.name
HAVING SUM(mf.profit) < 0
ORDER BY total_profit;

-- Specializations and the number of different equipment models they require
SELECT
    sp.name               AS specialization,
    COUNT(DISTINCT eq.id) AS equipment_count
FROM specialization sp
         LEFT JOIN specialization_equipment se ON se.specialization_id = sp.id
         LEFT JOIN equipment eq ON eq.id = se.equipment_id
GROUP BY sp.name
ORDER BY equipment_count DESC;

-- Destinations present in tourist waitlists but with no assigned missions
SELECT DISTINCT cb.name
FROM celestial_body cb
         JOIN tourist_waitlist tw ON tw.destination_id = cb.id
WHERE tw.mission_id IS NULL
EXCEPT
SELECT DISTINCT cb2.name
FROM celestial_body cb2
         JOIN mission m2 ON m2.destination_id = cb2.id;

-- Passengers without assignment to any mission
WITH
    scientists_without_entry AS (
        SELECT
            'scientist' AS role,
            s.id,
            s.last_name,
            s.first_name
        FROM scientist s
                 LEFT JOIN scientist_waitlist sw ON sw.scientist_id = s.id
        GROUP BY s.first_name, s.last_name, s.id
        HAVING COUNT(sw.mission_id) = 0
                                ),
    tourists_without_entry AS (
        SELECT
            'tourist' AS role,
            t.id,
            t.last_name,
            t.first_name
        FROM tourist t
                 LEFT JOIN tourist_waitlist tw ON tw.tourist_id = t.id
        GROUP BY t.first_name, t.last_name, t.id
        HAVING COUNT(tw.mission_id) = 0
                                )
SELECT *
FROM scientists_without_entry
UNION
SELECT *
FROM tourists_without_entry
ORDER BY id;

-- List of equipment for a given scientist
SELECT
    s.last_name,
    s.first_name,
    eq.name,
    eq.mass_kg
FROM scientist s
         JOIN specialization_equipment se ON se.specialization_id = s.specialization_id
         JOIN equipment eq ON eq.id = se.equipment_id
WHERE s.last_name = :target_scientist_last_name
  AND s.first_name = :target_scientist_first_name;

-- Tourists from target country
SELECT
    t.last_name,
    t.first_name
FROM tourist t
         JOIN country c ON c.id = t.nationality_country_id
WHERE c.name = :target_tourist_country;

-- Scientists with target specialization
SELECT
    s.id,
    s.last_name,
    s.first_name
FROM scientist s
         JOIN specialization sp ON sp.id = s.specialization_id
WHERE sp.name = :target_specialization;
