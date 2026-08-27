-- Mission income analysis with CUBE
WITH
    mission_counts AS (
        SELECT
            m.id,
            m.realizing_country_id,
            c.name       AS country_name,
            m.destination_id,
            cb.name      AS destination_name,
            m.cost,
            m.grant_amount,
            m.revenue_per_tourist,
            COUNT(tw.id) AS tourist_count
        FROM mission m
                 LEFT JOIN tourist_waitlist tw ON tw.mission_id = m.id
                 LEFT JOIN country c ON c.id = m.realizing_country_id
                 LEFT JOIN celestial_body cb ON cb.id = m.destination_id
        GROUP BY m.id,
                 m.realizing_country_id,
                 c.name,
                 m.destination_id,
                 cb.name,
                 m.cost,
                 m.grant_amount,
                 m.revenue_per_tourist
                      )
SELECT
    mc.country_name                                                                                AS "Realizing Country",
    mc.destination_name                                                                            AS "Mission Destination",
    COUNT(*)                                                                                       AS "Number of Missions",
    SUM(mc.tourist_count)                                                                          AS "Number of Tourists",
    SUM(mc.cost)                                                                                   AS "Total Cost",
    SUM(mc.grant_amount)                                                                           AS "Total Grant",
    CAST(SUM(CAST(mc.tourist_count AS NUMERIC(12, 2)) * mc.revenue_per_tourist) AS NUMERIC(12, 2)) AS "Total Tourist Revenue",
    CAST(SUM(mc.grant_amount + (CAST(mc.tourist_count AS NUMERIC(12, 2)) * mc.revenue_per_tourist) -
             mc.cost) AS NUMERIC(12, 2))                                                           AS "Profit"
FROM mission_counts mc
GROUP BY CUBE (mc.country_name, mc.destination_name)
ORDER BY mc.country_name, mc.destination_name;
