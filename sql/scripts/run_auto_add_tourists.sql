-- Script: run_auto_add_tourists.sql
-- Purpose: Calls the logic from `auto_add_tourists.sql` for each mission in the database.

DO
$$
DECLARE
v_mission_id INT;
BEGIN
FOR v_mission_id IN
SELECT id
FROM mission LOOP RAISE NOTICE 'Running auto add tourists for mission id=%', v_mission_id;
CALL auto_add_tourists(v_mission_id);
END LOOP;
    RAISE
NOTICE 'Finished running auto add tourists for all missions.';
END;
$$;
