-- 1. Countries
INSERT INTO country (name, iso_code)
VALUES ('Poland', 'POL');
INSERT INTO country (name, iso_code)
VALUES ('United States', 'USA');
INSERT INTO country (name, iso_code)
VALUES ('Russia', 'RUS');
INSERT INTO country (name, iso_code)
VALUES ('Germany', 'DEU');
INSERT INTO country (name, iso_code)
VALUES ('France', 'FRA');
INSERT INTO country (name, iso_code)
VALUES ('Japan', 'JPN');
INSERT INTO country (name, iso_code)
VALUES ('Canada', 'CAN');
INSERT INTO country (name, iso_code)
VALUES ('Brazil', 'BRA');
INSERT INTO country (name, iso_code)
VALUES ('India', 'IND');
INSERT INTO country (name, iso_code)
VALUES ('United Kingdom', 'GBR');
INSERT INTO country (name, iso_code)
VALUES ('Italy', 'ITA');
INSERT INTO country (name, iso_code)
VALUES ('Spain', 'ESP');

-- 2. Celestial bodies
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Sun', NULL);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Mercury', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Venus', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Earth', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Moon', 4);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Mars', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Phobos', 6);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Deimos', 6);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Jupiter', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Europa', 9);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Ganymede', 9);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Callisto', 9);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Io', 9);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Saturn', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Titan', 14);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Uranus', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Neptune', 1);
INSERT INTO celestial_body (name, parent_body_id)
VALUES ('Triton', 17);

-- 3. Spaceship models
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Orion', 6, 150);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Vega', 4, 90);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Atlas', 10, 250);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Hermes', 3, 60);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Ares', 7, 130);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Nova', 5, 110);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Aurora', 8, 175);
INSERT INTO spaceship_model (model_name, passenger_seats, payload_capacity_kg)
VALUES ('Phoenix', 9, 210);

-- 4. Equipment
INSERT INTO equipment (name, mass_kg)
VALUES ('Telescope', 50);
INSERT INTO equipment (name, mass_kg)
VALUES ('Spectrometer', 25);
INSERT INTO equipment (name, mass_kg)
VALUES ('Drill', 20);
INSERT INTO equipment (name, mass_kg)
VALUES ('Microscope', 15);
INSERT INTO equipment (name, mass_kg)
VALUES ('Sample kit', 30);
INSERT INTO equipment (name, mass_kg)
VALUES ('Research drone', 40);
INSERT INTO equipment (name, mass_kg)
VALUES ('Radar', 35);
INSERT INTO equipment (name, mass_kg)
VALUES ('Mobile laboratory', 60);
INSERT INTO equipment (name, mass_kg)
VALUES ('Multispectral camera', 18);
INSERT INTO equipment (name, mass_kg)
VALUES ('Mineralogical module', 22);
INSERT INTO equipment (name, mass_kg)
VALUES ('Atmospheric analyzer', 28);
INSERT INTO equipment (name, mass_kg)
VALUES ('Portable onboard computer', 12);

-- 5. Specializations
INSERT INTO specialization (name)
VALUES ('Astronomy');
INSERT INTO specialization (name)
VALUES ('Planetary geology');
INSERT INTO specialization (name)
VALUES ('Astrobiology');
INSERT INTO specialization (name)
VALUES ('Biology');
INSERT INTO specialization (name)
VALUES ('Robotics');
INSERT INTO specialization (name)
VALUES ('Space chemistry');
INSERT INTO specialization (name)
VALUES ('Cartography');
INSERT INTO specialization (name)
VALUES ('Space engineering');
INSERT INTO specialization (name)
VALUES ('Plasma physics');
INSERT INTO specialization (name)
VALUES ('Space meteorology');

-- 6. Specialization - Equipment
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (1, 1);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (1, 2);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (2, 3);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (3, 4);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (3, 5);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (4, 4);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (4, 8);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (5, 6);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (5, 7);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (6, 8);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (7, 9);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (8, 7);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (8, 10);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (9, 2);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (10, 9);
INSERT INTO specialization_equipment (specialization_id, equipment_id)
VALUES (10, 11);

-- 7. Universities
INSERT INTO university (name, country_id)
VALUES ('University of Warsaw', 1);
INSERT INTO university (name, country_id)
VALUES ('Warsaw University of Technology', 1);
INSERT INTO university (name, country_id)
VALUES ('Jagiellonian University', 1);
INSERT INTO university (name, country_id)
VALUES ('MIT', 2);
INSERT INTO university (name, country_id)
VALUES ('Harvard University', 2);
INSERT INTO university (name, country_id)
VALUES ('Moscow State University', 3);
INSERT INTO university (name, country_id)
VALUES ('Technical University of Munich', 4);
INSERT INTO university (name, country_id)
VALUES ('Paris-Saclay University', 5);
INSERT INTO university (name, country_id)
VALUES ('University of Tokyo', 6);
INSERT INTO university (name, country_id)
VALUES ('University of Toronto', 7);
INSERT INTO university (name, country_id)
VALUES ('University of São Paulo', 8);
INSERT INTO university (name, country_id)
VALUES ('IIT Delhi', 9);
INSERT INTO university (name, country_id)
VALUES ('University of Oxford', 10);
INSERT INTO university (name, country_id)
VALUES ('Polytechnic University of Milan', 11);
INSERT INTO university (name, country_id)
VALUES ('Complutense University of Madrid', 12);
INSERT INTO university (name, country_id)
VALUES ('Caltech', 2);
INSERT INTO university (name, country_id)
VALUES ('University of Montreal', 7);
INSERT INTO university (name, country_id)
VALUES ('Bangalore University', 9);
INSERT INTO university (name, country_id)
VALUES ('University of Barcelona', 12);
INSERT INTO university (name, country_id)
VALUES ('University of Lyon', 5);
INSERT INTO university (name, country_id)
VALUES ('University of Sydney', 10);
INSERT INTO university (name, country_id)
VALUES ('University of Rome', 11);
INSERT INTO university (name, country_id)
VALUES ('University of Hamburg', 4);
INSERT INTO university (name, country_id)
VALUES ('University of Krakow', 1);

-- 8. Scientists
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Jaroslaw', 'Nguyen', 1, 11);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Eve', 'Nguyen', 2, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Dominique', 'Adams', 9, 12);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Grazyna', 'Green', 9, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Henry', 'Martin', 3, 7);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Orestes', 'Diaz', 4, 4);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Halina', 'White', 10, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Nestor', 'Diaz', 9, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Richard', 'Lopez', 8, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Richard', 'King', 8, 13);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Adelaide', 'Carter', 6, 4);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Nestor', 'Hill', 9, 23);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Elena', 'Nguyen', 2, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Nika', 'White', 10, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Sophia', 'Brown', 3, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Sylvia', 'Hernandez', 10, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Mark', 'Torres', 8, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Pelargonia', 'Sanchez', 10, 21);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Felicia', 'Evans', 1, 23);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Thecla', 'Johnson', 6, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Danuta', 'Mitchell', 2, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Crispin', 'Harris', 5, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Hjalmar', 'Gonzalez', 5, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Halina', 'Nelson', 5, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Conrad', 'Rodriguez', 9, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Mark', 'Harris', 10, 12);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Theodore', 'Brown', 4, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Darius', 'Jones', 10, 17);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Ludmila', 'Moore', 9, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Hjalmar', 'White', 3, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Miroslaw', 'Garcia', 2, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gloryusz', 'Turner', 10, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Innocent', 'Harris', 9, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Elena', 'Wright', 1, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Valentin', 'Hall', 5, 22);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Crispin', 'Torres', 8, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Stephanie', 'Garcia', 5, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Roxana', 'Lee', 1, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Mieczyslaw', 'Smith', 8, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Paul', 'Lopez', 1, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Marian', 'Taylor', 8, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Sergius', 'Flores', 7, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Lech', 'Phillips', 10, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Justin', 'Martin', 1, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Patric', 'Williams', 7, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Berenice', 'Rodriguez', 3, 22);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Orestes', 'Martinez', 6, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Henry', 'Lee', 8, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Honorata', 'Thompson', 2, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Catherine', 'White', 1, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Zita', 'Nelson', 6, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Norbert', 'Jones', 5, 7);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('William', 'Wright', 3, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Yolanda', 'Nguyen', 8, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gregory', 'Wilson', 8, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Hjalmar', 'Diaz', 10, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Hjalmar', 'Scott', 8, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Prakseda', 'Robinson', 3, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Peter', 'Johnson', 1, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gertrude', 'Scott', 3, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Stanislaus', 'Smith', 1, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Yolanda', 'Nelson', 7, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Miroslaw', 'Lewis', 8, 13);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Dominique', 'Carter', 7, 14);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Miroslaw', 'Wright', 4, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Patricia', 'Lopez', 4, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Romuald', 'Thompson', 9, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Boleslaw', 'Adams', 1, 7);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Danuta', 'Torres', 7, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Bartholomew', 'Adams', 8, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Leonardo', 'Lee', 3, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Bartholomew', 'Davis', 8, 4);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Bernadette', 'Martinez', 10, 21);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Elena', 'Jackson', 4, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Adelaide', 'Nelson', 10, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Julia', 'Campbell', 8, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gloryusz', 'Anderson', 5, 7);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Oksana', 'Perez', 7, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Lech', 'Allen', 3, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Dolores', 'Hall', 7, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Malwina', 'Lee', 7, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Thomas', 'King', 3, 17);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Olga', 'Smith', 2, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Felicia', 'Lopez', 7, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Renata', 'Diaz', 1, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Faustin', 'Young', 8, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Francis', 'Smith', 9, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Inga', 'Rivera', 1, 12);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Katina', 'Sanchez', 4, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Adelaide', 'Robinson', 1, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Zita', 'Jones', 7, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Heidi', 'Smith', 1, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Zbigniew', 'Adams', 5, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Eve', 'Allen', 9, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Inga', 'Lee', 7, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('William', 'Nelson', 7, 4);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Cyril', 'Wilson', 10, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Raymond', 'Gonzalez', 2, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Henry', 'Scott', 7, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Pelargonia', 'Lewis', 1, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Waclawa', 'Anderson', 2, 23);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Patricia', 'Baker', 6, 12);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Alphonse', 'Turner', 3, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Natalie', 'Ramirez', 4, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Henry', 'Jones', 4, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Ludmila', 'Lewis', 3, 22);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Richard', 'Sanchez', 2, 13);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gertrude', 'Smith', 7, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Roxana', 'Young', 4, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Inga', 'Moore', 9, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Mary', 'White', 5, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Slawomir', 'Jones', 9, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Katina', 'Smith', 2, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Zita', 'Smith', 9, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Leonardo', 'Carter', 7, 13);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gertrude', 'Nelson', 9, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Nika', 'Taylor', 10, 11);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Raymond', 'Carter', 7, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Luke', 'Rivera', 9, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Slawomir', 'Lee', 7, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Natalie', 'Johnson', 2, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Darius', 'Gonzalez', 6, 17);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Pelargonia', 'Smith', 1, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Emery', 'Diaz', 8, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Catherine', 'Lee', 1, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Jacob', 'Lewis', 8, 2);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Christian', 'Johnson', 4, 7);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Conrad', 'Phillips', 7, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Malwina', 'Wright', 10, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Crispin', 'Miller', 9, 17);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Richard', 'Brown', 6, 13);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Michael', 'Jones', 1, 16);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Tessa', 'Mitchell', 3, 6);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Natalie', 'White', 5, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Alice', 'Roberts', 6, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Gregory', 'Thompson', 7, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Hedwig', 'Walker', 4, 11);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Marian', 'Lee', 2, 1);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Faustin', 'Martinez', 2, 11);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Andrew', 'Nguyen', 10, 17);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Irmina', 'Moore', 5, 9);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Elena', 'Clark', 1, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Eva', 'Jackson', 8, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Alice', 'Miller', 1, 14);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Alphonse', 'Adams', 2, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Thaddeus', 'Wilson', 6, 20);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Tessa', 'Hall', 4, 5);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Dolores', 'Perez', 10, 24);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Lech', 'Ramirez', 4, 18);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Thaddeus', 'Taylor', 1, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Celine', 'Baker', 4, 3);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Veronica', 'Williams', 1, 23);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Katina', 'Roberts', 4, 15);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Orestes', 'Harris', 8, 11);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Bozena', 'Torres', 1, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Petra', 'Wright', 6, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Malwina', 'Anderson', 6, 8);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Waclawa', 'Adams', 9, 10);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Adam', 'Jackson', 4, 19);
INSERT INTO scientist (first_name, last_name, specialization_id, university_id)
VALUES ('Innocent', 'Thompson', 9, 15);

-- 9. Tourists
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Johnson', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Popescu', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Fernandez', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Popescu', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Patel', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Tanaka', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Patel', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Johnson', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Muller', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Popescu', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Dubois', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Patel', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Fernandez', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Bianchi', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Garcia', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Garcia', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Patel', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Nowak', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Bianchi', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Brown', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Santos', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Lee', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Khan', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Patel', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Johnson', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Popescu', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Brown', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Johnson', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Smith', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Nowak', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Fernandez', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Smith', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Kowalski', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Dubois', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Wang', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Fernandez', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Brown', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Rossi', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Smith', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Fernandez', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Santos', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Smith', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Garcia', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Garcia', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Tanaka', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Tanaka', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Schmidt', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Johnson', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Brown', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Smith', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Kowalski', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Smith', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Rossi', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Johnson', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Dubois', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Khan', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Schmidt', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Fernandez', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Santos', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Lee', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Rossi', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Garcia', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Garcia', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Tanaka', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Bianchi', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Fernandez', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Muller', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Wang', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Johnson', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Muller', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Rossi', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Popescu', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Muller', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Bianchi', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Nowak', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Fernandez', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Johnson', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Brown', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Kowalski', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Rossi', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Wang', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Smith', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Brown', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Garcia', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Garcia', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Khan', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Rossi', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Kowalski', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Nowak', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Muller', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Popescu', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Dubois', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Fernandez', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Lee', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Santos', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Popescu', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Johnson', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Popescu', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Nowak', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Popescu', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Garcia', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Garcia', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Lee', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Schmidt', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Santos', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Tanaka', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Nowak', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Muller', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Wang', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Khan', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Dubois', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Khan', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Lee', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Santos', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Bianchi', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Dubois', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Wang', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Wang', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Santos', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Nowak', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Brown', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Lee', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Fernandez', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Kowalski', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Patel', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Khan', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Lee', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Schmidt', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Popescu', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Patel', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Schmidt', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Schmidt', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Muller', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Lee', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Kowalski', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Tanaka', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Rossi', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Smith', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Dubois', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Johnson', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Popescu', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Patel', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Lee', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Smith', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Brown', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Dubois', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Peter', 'Schmidt', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Rossi', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Popescu', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Bianchi', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Muller', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Nowak', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Johnson', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Santos', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Fernandez', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Lee', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Schmidt', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Dubois', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Rossi', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Bianchi', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Garcia', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Garcia', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Garcia', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Garcia', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Fernandez', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Garcia', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Garcia', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Kowalski', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Wang', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Tanaka', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Brown', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Schmidt', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Dubois', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Dubois', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Lee', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Kowalski', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Garcia', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Garcia', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Popescu', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Khan', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Popescu', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Kowalski', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Kowalski', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Garcia', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Garcia', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Brown', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Smith', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Patel', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Lee', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Schmidt', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Brown', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Patel', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Santos', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Santos', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Khan', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('James', 'Rossi', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Muller', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Bianchi', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Lucas', 'Fernandez', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Muller', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Fernandez', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Patel', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Tanaka', 7);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Rossi', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('David', 'Brown', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Wang', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Khan', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Nowak', 6);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Garcia', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Garcia', 3);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Nowak', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Patel', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Noah', 'Lee', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Brown', 8);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Maria', 'Rossi', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Carlos', 'Muller', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Olga', 'Johnson', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Anna', 'Dubois', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Smith', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Laura', 'Tanaka', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Wang', 5);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Wang', 10);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Garcia', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Akiko', 'Garcia', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Bianchi', 11);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Luca', 'Lee', 1);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Chen', 'Kowalski', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Sofia', 'Kowalski', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Patel', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Ravi', 'Tanaka', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emily', 'Tanaka', 12);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Emma', 'Khan', 4);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Yuki', 'Johnson', 2);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Matthew', 'Brown', 9);
INSERT INTO tourist (first_name, last_name, nationality_country_id)
VALUES ('Fatima', 'Santos', 11);

-- 10. Missions
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-01-01', '2027-01-14', 12, 5, 11, 26000.00, 152500.00, 203000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-01-21', '2027-02-04', 2, 7, 2, 27000.00, 155000.00, 206000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-02-10', '2027-02-25', 7, 6, 9, 28000.00, 157500.00, 209000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-03-02', '2027-03-18', 1, 4, 4, 29000.00, 160000.00, 212000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-03-22', '2027-04-08', 15, 7, 5, 30000.00, 162500.00, 215000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-04-11', '2027-04-29', 6, 5, 8, 31000.00, 165000.00, 218000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-05-01', '2027-05-20', 8, 7, 12, 32000.00, 167500.00, 221000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-05-21', '2027-06-10', 3, 5, 5, 33000.00, 170000.00, 224000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-06-10', '2027-06-22', 6, 8, 2, 34000.00, 172500.00, 227000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-06-30', '2027-07-13', 17, 6, 3, 35000.00, 175000.00, 230000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-07-20', '2027-08-03', 12, 5, 2, 36000.00, 177500.00, 233000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-08-09', '2027-08-24', 18, 3, 8, 37000.00, 180000.00, 236000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-08-29', '2027-09-14', 17, 6, 4, 38000.00, 182500.00, 239000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-09-18', '2027-10-05', 15, 7, 9, 39000.00, 185000.00, 242000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-10-08', '2027-10-26', 16, 1, 12, 40000.00, 187500.00, 245000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-10-28', '2027-11-16', 14, 3, 11, 41000.00, 190000.00, 248000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-11-17', '2027-12-07', 18, 2, 6, 42000.00, 192500.00, 251000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-12-07', '2027-12-19', 5, 4, 9, 43000.00, 195000.00, 254000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2027-12-27', '2028-01-09', 7, 6, 2, 44000.00, 197500.00, 257000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-01-16', '2028-01-30', 11, 8, 12, 45000.00, 200000.00, 260000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-02-05', '2028-02-20', 10, 5, 11, 46000.00, 202500.00, 263000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-02-25', '2028-03-12', 11, 1, 10, 47000.00, 205000.00, 266000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-03-16', '2028-04-02', 18, 7, 5, 48000.00, 207500.00, 269000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-04-05', '2028-04-23', 10, 1, 10, 49000.00, 210000.00, 272000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-04-25', '2028-05-14', 14, 3, 11, 50000.00, 212500.00, 275000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-05-15', '2028-06-04', 10, 7, 10, 51000.00, 215000.00, 278000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-06-04', '2028-06-16', 9, 4, 3, 52000.00, 217500.00, 281000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-06-24', '2028-07-07', 11, 8, 2, 53000.00, 220000.00, 284000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-07-14', '2028-07-28', 8, 8, 10, 54000.00, 222500.00, 287000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-08-03', '2028-08-18', 6, 7, 6, 55000.00, 225000.00, 290000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-08-23', '2028-09-08', 10, 8, 4, 56000.00, 227500.00, 293000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-09-12', '2028-09-29', 2, 8, 2, 57000.00, 230000.00, 296000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-10-02', '2028-10-20', 14, 1, 7, 58000.00, 232500.00, 299000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-10-22', '2028-11-10', 6, 1, 10, 59000.00, 235000.00, 302000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-11-11', '2028-12-01', 13, 4, 5, 60000.00, 237500.00, 305000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-12-01', '2028-12-13', 1, 2, 9, 61000.00, 240000.00, 308000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2028-12-21', '2029-01-03', 9, 4, 11, 62000.00, 242500.00, 311000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-01-10', '2029-01-24', 16, 6, 4, 63000.00, 245000.00, 314000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-01-30', '2029-02-14', 18, 3, 9, 64000.00, 247500.00, 317000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-02-19', '2029-03-07', 17, 4, 1, 65000.00, 250000.00, 320000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-03-11', '2029-03-28', 2, 5, 4, 66000.00, 252500.00, 323000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-03-31', '2029-04-18', 18, 6, 12, 67000.00, 255000.00, 326000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-04-20', '2029-05-09', 17, 5, 3, 68000.00, 257500.00, 329000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-05-10', '2029-05-30', 8, 4, 9, 69000.00, 260000.00, 332000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-05-30', '2029-06-11', 12, 7, 1, 70000.00, 262500.00, 335000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-06-19', '2029-07-02', 12, 8, 10, 71000.00, 265000.00, 338000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-07-09', '2029-07-23', 9, 2, 5, 72000.00, 267500.00, 341000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-07-29', '2029-08-13', 8, 4, 11, 73000.00, 270000.00, 344000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-08-18', '2029-09-03', 2, 3, 2, 74000.00, 272500.00, 347000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-09-07', '2029-09-24', 9, 4, 11, 75000.00, 275000.00, 350000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-09-27', '2029-10-15', 4, 4, 9, 76000.00, 277500.00, 353000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-10-17', '2029-11-05', 18, 3, 6, 77000.00, 280000.00, 356000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-11-06', '2029-11-26', 7, 2, 9, 78000.00, 282500.00, 359000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-11-26', '2029-12-08', 6, 1, 8, 79000.00, 285000.00, 362000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2029-12-16', '2029-12-29', 5, 6, 8, 80000.00, 287500.00, 365000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-01-05', '2030-01-19', 1, 6, 6, 81000.00, 290000.00, 368000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-01-25', '2030-02-09', 7, 8, 2, 82000.00, 292500.00, 371000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-02-14', '2030-03-02', 11, 6, 1, 83000.00, 295000.00, 374000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-03-06', '2030-03-23', 1, 2, 4, 84000.00, 297500.00, 377000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-03-26', '2030-04-13', 7, 8, 1, 85000.00, 300000.00, 380000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-04-15', '2030-05-04', 18, 3, 9, 86000.00, 302500.00, 383000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-05-05', '2030-05-25', 18, 6, 1, 87000.00, 305000.00, 386000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-05-25', '2030-06-06', 1, 7, 5, 88000.00, 307500.00, 389000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-06-14', '2030-06-27', 10, 1, 1, 89000.00, 310000.00, 392000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-07-04', '2030-07-18', 7, 8, 2, 90000.00, 312500.00, 395000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-07-24', '2030-08-08', 5, 6, 8, 91000.00, 315000.00, 398000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-08-13', '2030-08-29', 9, 4, 9, 92000.00, 317500.00, 401000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-09-02', '2030-09-19', 11, 3, 2, 93000.00, 320000.00, 404000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-09-22', '2030-10-10', 9, 7, 12, 94000.00, 322500.00, 407000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-10-12', '2030-10-31', 3, 2, 6, 95000.00, 325000.00, 410000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-11-01', '2030-11-21', 11, 7, 9, 96000.00, 327500.00, 413000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-11-21', '2030-12-03', 14, 7, 5, 97000.00, 330000.00, 416000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-12-16', '2030-12-27', 5, 6, 5, 181000.00, 419000.00, 542000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2030-12-31', '2031-01-12', 5, 7, 6, 183000.00, 422000.00, 546000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2031-01-15', '2031-01-23', 5, 5, 10, 185000.00, 425000.00, 550000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2031-01-30', '2031-02-08', 5, 4, 6, 187000.00, 428000.00, 554000.00);
INSERT INTO mission (start_date, end_date, destination_id, spaceship_model_id, realizing_country_id,
                     revenue_per_tourist, grant_amount, cost)
VALUES ('2031-02-14', '2031-02-24', 5, 3, 6, 189000.00, 431000.00, 558000.00);

-- 11. Scientist waitlist
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (1, 4, '2026-01-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (2, 2, '2026-01-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (3, 13, '2026-01-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (4, 1, '2026-01-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (5, 5, '2026-01-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (6, 16, '2026-01-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (7, 6, '2026-01-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (8, 12, '2026-01-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (9, 1, '2026-01-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (10, 2, '2026-01-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (11, 17, '2026-01-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (12, 10, '2026-01-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (13, 12, '2026-01-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (14, 14, '2026-01-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (15, 4, '2026-01-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (16, 17, '2026-01-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (17, 18, '2026-01-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (18, 3, '2026-01-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (19, 14, '2026-01-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (20, 14, '2026-01-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (21, 17, '2026-01-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (22, 5, '2026-01-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (23, 2, '2026-01-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (24, 17, '2026-01-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (25, 7, '2026-01-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (26, 8, '2026-01-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (27, 1, '2026-01-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (28, 5, '2026-01-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (29, 8, '2026-01-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (30, 17, '2026-01-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (31, 3, '2026-02-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (32, 11, '2026-02-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (33, 16, '2026-02-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (34, 1, '2026-02-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (35, 7, '2026-02-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (36, 18, '2026-02-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (37, 14, '2026-02-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (38, 11, '2026-02-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (39, 1, '2026-02-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (40, 17, '2026-02-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (41, 14, '2026-02-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (42, 7, '2026-02-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (43, 6, '2026-02-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (44, 6, '2026-02-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (45, 9, '2026-02-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (46, 6, '2026-02-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (47, 9, '2026-02-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (48, 3, '2026-02-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (49, 15, '2026-02-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (50, 9, '2026-02-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (51, 3, '2026-02-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (52, 16, '2026-02-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (53, 7, '2026-02-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (54, 15, '2026-02-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (55, 7, '2026-02-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (56, 7, '2026-02-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (57, 18, '2026-02-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (58, 11, '2026-02-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (59, 12, '2026-03-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (60, 6, '2026-03-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (61, 17, '2026-03-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (62, 8, '2026-03-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (63, 17, '2026-03-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (64, 12, '2026-03-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (65, 12, '2026-03-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (66, 2, '2026-03-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (67, 13, '2026-03-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (68, 12, '2026-03-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (69, 7, '2026-03-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (70, 16, '2026-03-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (71, 10, '2026-03-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (72, 5, '2026-03-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (73, 4, '2026-03-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (74, 9, '2026-03-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (75, 9, '2026-03-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (76, 10, '2026-03-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (77, 8, '2026-03-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (78, 10, '2026-03-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (79, 17, '2026-03-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (80, 14, '2026-03-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (81, 10, '2026-03-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (82, 2, '2026-03-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (83, 11, '2026-03-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (84, 15, '2026-03-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (85, 4, '2026-03-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (86, 9, '2026-03-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (87, 4, '2026-03-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (88, 5, '2026-03-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (89, 11, '2026-03-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (90, 4, '2026-04-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (91, 4, '2026-04-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (92, 9, '2026-04-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (93, 14, '2026-04-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (94, 1, '2026-04-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (95, 15, '2026-04-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (96, 6, '2026-04-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (97, 2, '2026-04-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (98, 3, '2026-04-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (99, 16, '2026-04-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (100, 17, '2026-04-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (101, 2, '2026-04-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (102, 17, '2026-04-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (103, 10, '2026-04-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (104, 6, '2026-04-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (105, 2, '2026-04-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (106, 14, '2026-04-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (107, 17, '2026-04-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (108, 17, '2026-04-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (109, 14, '2026-04-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (110, 10, '2026-04-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (111, 4, '2026-04-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (112, 13, '2026-04-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (113, 18, '2026-04-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (114, 15, '2026-04-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (115, 16, '2026-04-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (116, 16, '2026-04-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (117, 16, '2026-04-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (118, 16, '2026-04-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (119, 3, '2026-04-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (120, 1, '2026-05-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (121, 14, '2026-05-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (122, 9, '2026-05-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (123, 5, '2026-05-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (124, 4, '2026-05-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (125, 5, '2026-05-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (126, 12, '2026-05-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (127, 3, '2026-05-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (128, 10, '2026-05-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (129, 15, '2026-05-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (130, 4, '2026-05-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (131, 16, '2026-05-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (132, 8, '2026-05-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (133, 9, '2026-05-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (134, 10, '2026-05-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (135, 13, '2026-05-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (136, 10, '2026-05-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (137, 13, '2026-05-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (138, 18, '2026-05-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (139, 5, '2026-05-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (140, 11, '2026-05-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (141, 15, '2026-05-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (142, 5, '2026-05-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (143, 16, '2026-05-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (144, 2, '2026-05-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (145, 1, '2026-05-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (146, 13, '2026-05-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (147, 18, '2026-05-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (148, 18, '2026-05-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (149, 14, '2026-05-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (150, 1, '2026-05-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (151, 4, '2026-06-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (152, 11, '2026-06-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (153, 18, '2026-06-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (154, 10, '2026-06-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (155, 17, '2026-06-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (156, 17, '2026-06-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (157, 15, '2026-06-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (158, 14, '2026-06-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (159, 15, '2026-06-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (160, 18, '2026-06-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (1, 5, '2026-07-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (2, 17, '2026-07-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (3, 14, '2026-07-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (4, 16, '2026-07-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (5, 8, '2026-07-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (6, 13, '2026-07-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (7, 2, '2026-07-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (8, 11, '2026-07-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (9, 9, '2026-07-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (10, 8, '2026-07-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (11, 14, '2026-07-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (12, 12, '2026-08-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (13, 4, '2026-08-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (14, 4, '2026-08-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (15, 13, '2026-08-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (16, 1, '2026-08-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (17, 2, '2026-08-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (18, 16, '2026-08-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (19, 8, '2026-08-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (20, 4, '2026-08-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (21, 6, '2026-08-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (22, 8, '2026-08-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (23, 4, '2026-08-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (24, 18, '2026-08-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (25, 12, '2026-08-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (26, 6, '2026-08-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (27, 13, '2026-08-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (28, 12, '2026-08-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (29, 11, '2026-08-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (30, 2, '2026-08-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (31, 17, '2026-08-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (32, 6, '2026-08-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (33, 12, '2026-08-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (34, 4, '2026-08-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (35, 5, '2026-08-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (36, 8, '2026-08-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (37, 3, '2026-08-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (38, 4, '2026-08-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (39, 1, '2026-08-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (40, 2, '2026-08-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (41, 17, '2026-08-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (42, 11, '2026-08-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (43, 18, '2026-09-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (44, 4, '2026-09-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (45, 9, '2026-09-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (46, 12, '2026-09-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (47, 2, '2026-09-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (48, 14, '2026-09-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (49, 13, '2026-09-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (50, 5, '2026-09-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (51, 11, '2026-09-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (52, 7, '2026-09-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (53, 5, '2026-09-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (54, 18, '2026-09-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (55, 14, '2026-09-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (56, 18, '2026-09-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (57, 16, '2026-09-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (58, 6, '2026-09-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (59, 14, '2026-09-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (60, 12, '2026-09-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (61, 1, '2026-09-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (62, 2, '2026-09-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (63, 2, '2026-09-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (64, 4, '2026-09-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (65, 6, '2026-09-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (66, 4, '2026-09-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (67, 8, '2026-09-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (68, 8, '2026-09-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (69, 1, '2026-09-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (70, 7, '2026-09-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (71, 11, '2026-09-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (72, 10, '2026-09-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (73, 8, '2026-10-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (74, 2, '2026-10-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (75, 13, '2026-10-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (76, 3, '2026-10-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (77, 14, '2026-10-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (78, 15, '2026-10-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (79, 8, '2026-10-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (80, 4, '2026-10-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (81, 9, '2026-10-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (82, 16, '2026-10-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (83, 15, '2026-10-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (84, 10, '2026-10-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (85, 13, '2026-10-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (86, 14, '2026-10-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (87, 9, '2026-10-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (88, 1, '2026-10-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (89, 17, '2026-10-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (90, 9, '2026-10-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (91, 12, '2026-10-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (92, 8, '2026-10-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (93, 2, '2026-10-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (94, 17, '2026-10-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (95, 2, '2026-10-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (96, 15, '2026-10-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (97, 9, '2026-10-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (98, 13, '2026-10-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (99, 8, '2026-10-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (100, 17, '2026-10-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (101, 6, '2026-10-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (102, 16, '2026-10-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (103, 15, '2026-10-31 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (104, 2, '2026-11-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (105, 14, '2026-11-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (106, 13, '2026-11-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (107, 9, '2026-11-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (108, 12, '2026-11-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (109, 4, '2026-11-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (110, 17, '2026-11-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (111, 8, '2026-11-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (112, 16, '2026-11-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (113, 2, '2026-11-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (114, 11, '2026-11-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (115, 18, '2026-11-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (116, 2, '2026-11-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (117, 16, '2026-11-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (118, 16, '2026-11-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (119, 11, '2026-11-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (120, 3, '2026-11-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (121, 13, '2026-11-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (122, 16, '2026-11-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (123, 10, '2026-11-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (124, 8, '2026-11-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (125, 15, '2026-11-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (126, 11, '2026-11-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (127, 1, '2026-11-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (128, 5, '2026-11-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (129, 15, '2026-11-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (130, 15, '2026-11-27 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (131, 12, '2026-11-28 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (132, 5, '2026-11-29 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (133, 10, '2026-11-30 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (134, 7, '2026-12-01 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (135, 3, '2026-12-02 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (136, 9, '2026-12-03 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (137, 7, '2026-12-04 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (138, 8, '2026-12-05 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (139, 16, '2026-12-06 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (140, 2, '2026-12-07 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (141, 4, '2026-12-08 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (142, 12, '2026-12-09 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (143, 7, '2026-12-10 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (144, 1, '2026-12-11 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (145, 3, '2026-12-12 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (146, 2, '2026-12-13 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (147, 10, '2026-12-14 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (148, 18, '2026-12-15 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (149, 4, '2026-12-16 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (150, 1, '2026-12-17 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (151, 15, '2026-12-18 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (152, 17, '2026-12-19 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (153, 7, '2026-12-20 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (154, 8, '2026-12-21 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (155, 3, '2026-12-22 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (156, 2, '2026-12-23 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (157, 7, '2026-12-24 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (158, 13, '2026-12-25 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (159, 17, '2026-12-26 08:00:00', NULL);
INSERT INTO scientist_waitlist (scientist_id, destination_id, waitlist_date, mission_id)
VALUES (160, 13, '2026-12-27 08:00:00', NULL);

-- 12. Tourist waitlist
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (1, 5, '2026-02-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (2, 10, '2026-02-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (3, 16, '2026-02-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (4, 10, '2026-02-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (5, 4, '2026-02-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (6, 7, '2026-02-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (7, 11, '2026-02-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (8, 16, '2026-02-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (9, 1, '2026-02-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (10, 15, '2026-02-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (11, 6, '2026-02-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (12, 12, '2026-02-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (13, 1, '2026-02-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (14, 15, '2026-02-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (15, 18, '2026-02-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (16, 4, '2026-02-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (17, 2, '2026-02-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (18, 11, '2026-02-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (19, 13, '2026-02-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (20, 12, '2026-02-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (21, 1, '2026-02-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (22, 15, '2026-02-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (23, 6, '2026-02-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (24, 18, '2026-02-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (25, 8, '2026-02-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (26, 6, '2026-02-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (27, 3, '2026-02-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (28, 6, '2026-03-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (29, 4, '2026-03-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (30, 1, '2026-03-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (31, 16, '2026-03-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (32, 13, '2026-03-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (33, 8, '2026-03-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (34, 8, '2026-03-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (35, 7, '2026-03-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (36, 6, '2026-03-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (37, 1, '2026-03-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (38, 7, '2026-03-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (39, 9, '2026-03-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (40, 8, '2026-03-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (41, 2, '2026-03-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (42, 11, '2026-03-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (43, 10, '2026-03-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (44, 5, '2026-03-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (45, 17, '2026-03-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (46, 11, '2026-03-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (47, 14, '2026-03-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (48, 18, '2026-03-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (49, 10, '2026-03-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (50, 2, '2026-03-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (51, 15, '2026-03-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (52, 6, '2026-03-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (53, 17, '2026-03-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (54, 12, '2026-03-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (55, 16, '2026-03-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (56, 10, '2026-03-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (57, 17, '2026-03-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (58, 10, '2026-03-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (59, 6, '2026-04-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (60, 8, '2026-04-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (61, 15, '2026-04-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (62, 4, '2026-04-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (63, 13, '2026-04-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (64, 12, '2026-04-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (65, 12, '2026-04-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (66, 9, '2026-04-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (67, 14, '2026-04-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (68, 15, '2026-04-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (69, 13, '2026-04-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (70, 16, '2026-04-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (71, 2, '2026-04-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (72, 14, '2026-04-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (73, 8, '2026-04-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (74, 3, '2026-04-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (75, 11, '2026-04-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (76, 7, '2026-04-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (77, 17, '2026-04-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (78, 18, '2026-04-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (79, 10, '2026-04-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (80, 2, '2026-04-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (81, 13, '2026-04-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (82, 4, '2026-04-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (83, 1, '2026-04-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (84, 11, '2026-04-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (85, 4, '2026-04-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (86, 11, '2026-04-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (87, 11, '2026-04-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (88, 4, '2026-04-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (89, 14, '2026-05-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (90, 4, '2026-05-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (91, 17, '2026-05-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (92, 16, '2026-05-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (93, 13, '2026-05-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (94, 10, '2026-05-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (95, 10, '2026-05-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (96, 17, '2026-05-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (97, 8, '2026-05-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (98, 6, '2026-05-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (99, 2, '2026-05-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (100, 4, '2026-05-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (101, 4, '2026-05-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (102, 1, '2026-05-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (103, 14, '2026-05-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (104, 15, '2026-05-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (105, 7, '2026-05-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (106, 2, '2026-05-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (107, 16, '2026-05-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (108, 6, '2026-05-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (109, 3, '2026-05-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (110, 3, '2026-05-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (111, 1, '2026-05-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (112, 12, '2026-05-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (113, 11, '2026-05-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (114, 1, '2026-05-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (115, 13, '2026-05-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (116, 15, '2026-05-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (117, 4, '2026-05-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (118, 17, '2026-05-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (119, 10, '2026-05-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (120, 6, '2026-06-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (121, 11, '2026-06-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (122, 14, '2026-06-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (123, 9, '2026-06-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (124, 3, '2026-06-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (125, 5, '2026-06-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (126, 2, '2026-06-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (127, 17, '2026-06-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (128, 5, '2026-06-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (129, 8, '2026-06-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (130, 9, '2026-06-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (131, 16, '2026-06-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (132, 6, '2026-06-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (133, 9, '2026-06-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (134, 16, '2026-06-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (135, 5, '2026-06-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (136, 2, '2026-06-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (137, 3, '2026-06-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (138, 10, '2026-06-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (139, 7, '2026-06-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (140, 15, '2026-06-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (141, 13, '2026-06-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (142, 10, '2026-06-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (143, 7, '2026-06-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (144, 12, '2026-06-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (145, 4, '2026-06-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (146, 14, '2026-06-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (147, 8, '2026-06-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (148, 8, '2026-06-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (149, 14, '2026-06-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (150, 10, '2026-07-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (151, 13, '2026-07-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (152, 12, '2026-07-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (153, 18, '2026-07-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (154, 14, '2026-07-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (155, 15, '2026-07-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (156, 12, '2026-07-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (157, 3, '2026-07-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (158, 14, '2026-07-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (159, 14, '2026-07-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (160, 11, '2026-07-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (161, 3, '2026-07-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (162, 13, '2026-07-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (163, 7, '2026-07-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (164, 17, '2026-07-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (165, 15, '2026-07-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (166, 6, '2026-07-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (167, 7, '2026-07-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (168, 10, '2026-07-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (169, 14, '2026-07-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (170, 5, '2026-07-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (171, 7, '2026-07-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (172, 12, '2026-07-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (173, 13, '2026-07-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (174, 18, '2026-07-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (175, 14, '2026-07-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (176, 18, '2026-07-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (177, 16, '2026-07-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (178, 13, '2026-07-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (179, 6, '2026-07-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (180, 1, '2026-07-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (181, 1, '2026-08-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (182, 11, '2026-08-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (183, 12, '2026-08-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (184, 1, '2026-08-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (185, 16, '2026-08-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (186, 17, '2026-08-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (187, 4, '2026-08-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (188, 11, '2026-08-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (189, 7, '2026-08-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (190, 7, '2026-08-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (191, 18, '2026-08-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (192, 11, '2026-08-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (193, 1, '2026-08-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (194, 6, '2026-08-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (195, 5, '2026-08-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (196, 18, '2026-08-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (197, 9, '2026-08-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (198, 10, '2026-08-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (199, 2, '2026-08-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (200, 2, '2026-08-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (201, 13, '2026-08-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (202, 3, '2026-08-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (203, 5, '2026-08-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (204, 1, '2026-08-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (205, 18, '2026-08-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (206, 1, '2026-08-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (207, 11, '2026-08-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (208, 11, '2026-08-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (209, 12, '2026-08-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (210, 13, '2026-08-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (211, 7, '2026-08-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (212, 16, '2026-09-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (213, 5, '2026-09-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (214, 4, '2026-09-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (215, 18, '2026-09-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (216, 14, '2026-09-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (217, 15, '2026-09-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (218, 1, '2026-09-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (219, 7, '2026-09-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (220, 16, '2026-09-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (221, 14, '2026-09-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (222, 16, '2026-09-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (223, 5, '2026-09-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (224, 7, '2026-09-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (225, 8, '2026-09-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (226, 17, '2026-09-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (227, 18, '2026-09-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (228, 6, '2026-09-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (229, 2, '2026-09-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (230, 14, '2026-09-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (231, 14, '2026-09-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (232, 6, '2026-09-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (233, 3, '2026-09-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (234, 3, '2026-09-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (235, 5, '2026-09-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (236, 10, '2026-09-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (237, 8, '2026-09-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (238, 13, '2026-09-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (239, 2, '2026-09-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (240, 17, '2026-09-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (1, 16, '2026-08-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (2, 4, '2026-08-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (3, 14, '2026-08-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (4, 18, '2026-08-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (5, 8, '2026-08-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (6, 17, '2026-08-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (7, 17, '2026-08-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (8, 12, '2026-08-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (9, 18, '2026-08-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (10, 11, '2026-08-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (11, 3, '2026-08-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (12, 14, '2026-09-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (13, 12, '2026-09-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (14, 18, '2026-09-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (15, 3, '2026-09-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (16, 10, '2026-09-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (17, 7, '2026-09-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (18, 12, '2026-09-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (19, 15, '2026-09-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (20, 13, '2026-09-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (21, 15, '2026-09-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (22, 4, '2026-09-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (23, 7, '2026-09-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (24, 13, '2026-09-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (25, 15, '2026-09-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (26, 10, '2026-09-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (27, 2, '2026-09-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (28, 10, '2026-09-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (29, 17, '2026-09-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (30, 6, '2026-09-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (31, 7, '2026-09-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (32, 3, '2026-09-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (33, 18, '2026-09-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (34, 11, '2026-09-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (35, 4, '2026-09-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (36, 1, '2026-09-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (37, 10, '2026-09-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (38, 13, '2026-09-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (39, 5, '2026-09-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (40, 11, '2026-09-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (41, 7, '2026-09-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (42, 5, '2026-10-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (43, 3, '2026-10-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (44, 18, '2026-10-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (45, 16, '2026-10-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (46, 15, '2026-10-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (47, 7, '2026-10-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (48, 12, '2026-10-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (49, 10, '2026-10-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (50, 3, '2026-10-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (51, 17, '2026-10-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (52, 4, '2026-10-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (53, 17, '2026-10-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (54, 13, '2026-10-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (55, 16, '2026-10-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (56, 7, '2026-10-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (57, 3, '2026-10-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (58, 17, '2026-10-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (59, 7, '2026-10-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (60, 9, '2026-10-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (61, 11, '2026-10-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (62, 13, '2026-10-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (63, 14, '2026-10-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (64, 4, '2026-10-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (65, 5, '2026-10-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (66, 9, '2026-10-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (67, 18, '2026-10-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (68, 10, '2026-10-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (69, 16, '2026-10-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (70, 14, '2026-10-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (71, 3, '2026-10-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (72, 7, '2026-10-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (73, 2, '2026-11-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (74, 9, '2026-11-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (75, 15, '2026-11-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (76, 13, '2026-11-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (77, 6, '2026-11-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (78, 14, '2026-11-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (79, 3, '2026-11-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (80, 5, '2026-11-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (81, 12, '2026-11-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (82, 4, '2026-11-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (83, 17, '2026-11-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (84, 4, '2026-11-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (85, 7, '2026-11-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (86, 4, '2026-11-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (87, 1, '2026-11-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (88, 6, '2026-11-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (89, 18, '2026-11-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (90, 15, '2026-11-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (91, 13, '2026-11-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (92, 17, '2026-11-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (93, 17, '2026-11-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (94, 16, '2026-11-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (95, 14, '2026-11-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (96, 2, '2026-11-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (97, 2, '2026-11-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (98, 1, '2026-11-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (99, 18, '2026-11-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (100, 16, '2026-11-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (101, 11, '2026-11-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (102, 12, '2026-11-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (103, 6, '2026-12-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (104, 15, '2026-12-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (105, 13, '2026-12-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (106, 9, '2026-12-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (107, 3, '2026-12-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (108, 16, '2026-12-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (109, 16, '2026-12-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (110, 3, '2026-12-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (111, 16, '2026-12-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (112, 8, '2026-12-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (113, 2, '2026-12-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (114, 6, '2026-12-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (115, 12, '2026-12-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (116, 6, '2026-12-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (117, 7, '2026-12-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (118, 4, '2026-12-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (119, 4, '2026-12-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (120, 15, '2026-12-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (121, 3, '2026-12-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (122, 9, '2026-12-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (123, 6, '2026-12-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (124, 17, '2026-12-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (125, 12, '2026-12-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (126, 18, '2026-12-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (127, 2, '2026-12-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (128, 4, '2026-12-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (129, 10, '2026-12-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (130, 2, '2026-12-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (131, 2, '2026-12-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (132, 11, '2026-12-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (133, 17, '2026-12-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (134, 4, '2027-01-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (135, 7, '2027-01-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (136, 13, '2027-01-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (137, 1, '2027-01-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (138, 18, '2027-01-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (139, 12, '2027-01-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (140, 14, '2027-01-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (141, 10, '2027-01-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (142, 15, '2027-01-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (143, 9, '2027-01-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (144, 15, '2027-01-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (145, 18, '2027-01-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (146, 14, '2027-01-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (147, 15, '2027-01-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (148, 8, '2027-01-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (149, 13, '2027-01-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (150, 3, '2027-01-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (151, 14, '2027-01-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (152, 10, '2027-01-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (153, 2, '2027-01-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (154, 2, '2027-01-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (155, 8, '2027-01-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (156, 5, '2027-01-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (157, 3, '2027-01-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (158, 9, '2027-01-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (159, 13, '2027-01-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (160, 9, '2027-01-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (161, 4, '2027-01-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (162, 7, '2027-01-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (163, 3, '2027-01-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (164, 11, '2027-01-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (165, 14, '2027-02-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (166, 14, '2027-02-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (167, 1, '2027-02-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (168, 10, '2027-02-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (169, 5, '2027-02-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (170, 3, '2027-02-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (171, 18, '2027-02-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (172, 6, '2027-02-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (173, 10, '2027-02-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (174, 10, '2027-02-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (175, 9, '2027-02-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (176, 12, '2027-02-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (177, 17, '2027-02-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (178, 18, '2027-02-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (179, 3, '2027-02-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (180, 18, '2027-02-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (181, 10, '2027-02-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (182, 16, '2027-02-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (183, 11, '2027-02-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (184, 17, '2027-02-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (185, 18, '2027-02-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (186, 10, '2027-02-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (187, 14, '2027-02-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (188, 6, '2027-02-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (189, 2, '2027-02-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (190, 13, '2027-02-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (191, 7, '2027-02-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (192, 5, '2027-02-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (193, 9, '2027-03-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (194, 14, '2027-03-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (195, 1, '2027-03-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (196, 8, '2027-03-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (197, 15, '2027-03-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (198, 6, '2027-03-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (199, 13, '2027-03-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (200, 11, '2027-03-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (201, 15, '2027-03-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (202, 3, '2027-03-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (203, 3, '2027-03-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (204, 18, '2027-03-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (205, 4, '2027-03-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (206, 4, '2027-03-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (207, 13, '2027-03-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (208, 9, '2027-03-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (209, 6, '2027-03-17 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (210, 17, '2027-03-18 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (211, 15, '2027-03-19 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (212, 4, '2027-03-20 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (213, 8, '2027-03-21 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (214, 12, '2027-03-22 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (215, 3, '2027-03-23 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (216, 10, '2027-03-24 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (217, 6, '2027-03-25 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (218, 11, '2027-03-26 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (219, 1, '2027-03-27 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (220, 18, '2027-03-28 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (221, 17, '2027-03-29 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (222, 1, '2027-03-30 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (223, 8, '2027-03-31 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (224, 17, '2027-04-01 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (225, 12, '2027-04-02 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (226, 9, '2027-04-03 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (227, 6, '2027-04-04 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (228, 6, '2027-04-05 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (229, 8, '2027-04-06 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (230, 5, '2027-04-07 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (231, 10, '2027-04-08 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (232, 12, '2027-04-09 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (233, 5, '2027-04-10 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (234, 4, '2027-04-11 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (235, 12, '2027-04-12 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (236, 1, '2027-04-13 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (237, 8, '2027-04-14 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (238, 5, '2027-04-15 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (239, 14, '2027-04-16 09:00:00', NULL);
INSERT INTO tourist_waitlist (tourist_id, destination_id, waitlist_date, mission_id)
VALUES (240, 10, '2027-04-17 09:00:00', NULL);

-- 13. Country conflicts
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (2, 3);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (2, 9);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (3, 4);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (4, 5);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (5, 6);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (7, 8);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (10, 11);
INSERT INTO country_conflict (country_a_id, country_b_id)
VALUES (11, 12);
