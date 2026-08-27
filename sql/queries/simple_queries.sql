-- Calculate total equipment mass for each scientist based on their specialization
SELECT
    s.id,
    s.first_name,
    s.last_name,
    sp.name         AS specialization,
    SUM(eq.mass_kg) AS equipment_mass
FROM scientist s
         LEFT JOIN specialization sp ON s.specialization_id = sp.id
         LEFT JOIN specialization_equipment se ON sp.id = se.specialization_id
         LEFT JOIN equipment eq ON se.equipment_id = eq.id
GROUP BY s.id, s.first_name, s.last_name, sp.name
ORDER BY SUM(eq.mass_kg) DESC, specialization, s.last_name;
