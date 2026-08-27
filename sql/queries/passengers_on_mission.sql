\set target_mission_id 13

-- List all passengers (tourists and scientists) assigned to a specific mission
SELECT passenger_id, role, first_name, last_name, equipment_mass_kg, specialization
FROM (
         SELECT
             t.id      AS passenger_id,
             'tourist' AS role,
             tw.mission_id,
             t.first_name,
             t.last_name,
             0         AS equipment_mass_kg,
             NULL      AS specialization
         FROM tourist_waitlist tw
                  LEFT JOIN tourist t ON t.id = tw.tourist_id
         UNION ALL
         SELECT
             s.id                         AS passenger_id,
             'scientist'                  AS role,
             sw.mission_id,
             s.first_name,
             s.last_name,
             COALESCE(SUM(eq.mass_kg), 0) AS equipment_mass_kg,
             sp.name                      AS specialization
         FROM scientist_waitlist sw
                  JOIN scientist s ON s.id = sw.scientist_id
                  JOIN specialization sp ON sp.id = s.specialization_id
                  LEFT JOIN specialization_equipment se ON se.specialization_id = s.specialization_id
                  LEFT JOIN equipment eq ON eq.id = se.equipment_id
         GROUP BY sw.id, sw.mission_id, s.first_name, s.last_name, sp.name, s.id
     ) AS passenger_data
WHERE mission_id = :target_mission_id
ORDER BY role, last_name, first_name;
