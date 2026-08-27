-- File: auto_add_scientists.sql
-- Purpose: Automatically adds scientists to a given mission based on
-- priorities and capacity.

CREATE OR REPLACE PROCEDURE auto_add_scientists(p_mission_id INT)
    LANGUAGE plpgsql
AS
$$
BEGIN
    WITH
        mission_target AS (
            SELECT
                m.id  AS mission_id,
                m.destination_id,
                m.realizing_country_id,
                m.start_date,
                m.end_date,
                sm.passenger_seats,
                sm.payload_capacity_kg,
                (
                    SELECT COALESCE(SUM(eq.mass_kg), 0)
                    FROM scientist_waitlist sw
                             JOIN scientist s ON s.id = sw.scientist_id
                             JOIN specialization_equipment se ON se.specialization_id = s.specialization_id
                             JOIN equipment eq ON eq.id = se.equipment_id
                    WHERE sw.mission_id = m.id
                )     AS used_payload_capacity_kg,
                (
                    SELECT COUNT(*)
                    FROM scientist_waitlist
                    WHERE mission_id = m.id
                ) + (
                    SELECT COUNT(*)
                    FROM tourist_waitlist
                    WHERE mission_id = m.id
                    ) AS used_passenger_seats
            FROM mission m
                     JOIN spaceship_model sm ON sm.id = m.spaceship_model_id
            WHERE m.id = p_mission_id
            GROUP BY sm.passenger_seats, sm.payload_capacity_kg, m.end_date, m.start_date, m.realizing_country_id,
                     m.destination_id, m.id
                          ),
        scientist_queue AS (
            SELECT
                sw.id,
                sw.scientist_id,
                sw.waitlist_date,
                s.specialization_id,
                CASE
                    WHEN u.country_id = mt.realizing_country_id THEN 0
                    ELSE 1
                    END                                                                    AS country_priority,
                ROW_NUMBER() OVER (PARTITION BY sw.scientist_id ORDER BY sw.waitlist_date) AS dedup_rn
            FROM scientist_waitlist sw
                     JOIN mission_target mt ON mt.destination_id = sw.destination_id
                     JOIN scientist s ON s.id = sw.scientist_id
                     JOIN university u ON u.id = s.university_id
            WHERE sw.mission_id IS NULL
              AND NOT EXISTS
            (
                SELECT 1
                FROM country_conflict cc
                WHERE (cc.country_a_id = u.country_id AND cc.country_b_id = mt.realizing_country_id)
                   OR (cc.country_b_id = u.country_id AND cc.country_a_id = mt.realizing_country_id)
            )
              AND NOT EXISTS
            (
                SELECT 1
                FROM scientist_waitlist sw2
                         JOIN mission m2 ON m2.id = sw2.mission_id
                WHERE sw2.scientist_id = sw.scientist_id
                  AND m2.start_date <= mt.end_date
                  AND m2.end_date >= mt.start_date
            )
                          ),
        equipment_needs AS (
            SELECT
                q.id,
                q.scientist_id,
                q.waitlist_date,
                q.country_priority,
                COALESCE(SUM(eq.mass_kg), 0) AS equipment_mass
            FROM scientist_queue q
                     LEFT JOIN specialization_equipment se ON se.specialization_id = q.specialization_id
                     LEFT JOIN equipment eq ON eq.id = se.equipment_id
            WHERE q.dedup_rn = 1
            GROUP BY q.id, q.scientist_id, q.waitlist_date, q.country_priority
                          ),
        sorted_queue AS (
            SELECT
                en.*,
                ROW_NUMBER() OVER (ORDER BY en.country_priority, en.waitlist_date, en.id)           AS queue_number,
                SUM(en.equipment_mass) OVER (ORDER BY en.country_priority, en.waitlist_date, en.id) AS total_mass,
                COUNT(*) OVER (ORDER BY en.country_priority, en.waitlist_date, en.id)               AS total_people
            FROM equipment_needs en
                          ),
        to_assign AS (
            SELECT sq.*, mt.mission_id
            FROM sorted_queue sq
                     CROSS JOIN mission_target mt
            WHERE sq.total_mass <= mt.payload_capacity_kg - mt.used_payload_capacity_kg
              AND sq.total_people <= mt.passenger_seats - mt.used_passenger_seats
                          )
    UPDATE scientist_waitlist sw
    SET mission_id = ta.mission_id
    FROM to_assign ta
    WHERE sw.id = ta.id;
END;
$$;
