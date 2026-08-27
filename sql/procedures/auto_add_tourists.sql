-- File: auto_add_tourists.sql
-- Purpose: Automatically adds tourists to a given mission based on priorities and capacity.

CREATE
OR REPLACE PROCEDURE auto_add_tourists(p_mission_id INT)
LANGUAGE plpgsql
AS $$
BEGIN
WITH
    mission_target AS (
        SELECT
            m.id  AS mission_id,
            m.destination_id,
            m.start_date,
            m.end_date,
            sm.passenger_seats,
            m.realizing_country_id,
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
                 JOIN spaceship_model sm ON m.spaceship_model_id = sm.id
        WHERE m.id = p_mission_id
                      ),
    tourist_queue AS (
        SELECT
            tw.id,
            tw.tourist_id,
            tw.waitlist_date,
            CASE
                WHEN t.nationality_country_id = mt.realizing_country_id THEN 0
                ELSE 1
                END AS   country_priority,
            ROW_NUMBER() OVER (PARTITION BY tw.tourist_id ORDER BY tw.waitlist_date) AS dedup_rn
        FROM tourist_waitlist tw
                 JOIN mission_target mt ON mt.destination_id = tw.destination_id
                 JOIN tourist t ON t.id = tw.tourist_id
        WHERE tw.mission_id IS NULL
          AND NOT EXISTS
        (
            SELECT 1
            FROM country_conflict cc
            WHERE (cc.country_a_id = t.nationality_country_id AND cc.country_b_id = mt.realizing_country_id)
               OR (cc.country_b_id = t.nationality_country_id AND cc.country_a_id = mt.realizing_country_id)
        )
          AND NOT EXISTS
        (
            SELECT 1
            FROM tourist_waitlist tw2
                     JOIN mission m2 ON m2.id = tw2.mission_id
            WHERE tw2.tourist_id = tw.tourist_id
              AND mt.start_date <= m2.end_date
              AND mt.end_date >= m2.start_date
        )
                      ),
    sorted_queue AS (
        SELECT
            tq.id,
            tq.tourist_id,
            ROW_NUMBER() OVER (ORDER BY tq.country_priority, tq.waitlist_date, tq.id) AS queue_number
        FROM tourist_queue tq
        WHERE tq.dedup_rn = 1
                      ),
    to_assign AS (
        SELECT sq.id, sq.tourist_id, sq.queue_number, mt.mission_id
        FROM sorted_queue sq
                 CROSS JOIN mission_target mt
        WHERE sq.queue_number <= mt.passenger_seats - mt.used_passenger_seats
                      )
UPDATE tourist_waitlist tw
SET mission_id = ta.mission_id FROM to_assign ta
WHERE tw.id = ta.id;
END;
$$;
