# Summary

The system will store data necessary for managing space missions. Each mission will be carried out by a spaceship, which
will have a specific amount of space on board to take passengers (scientists and tourists) in number of people and space
for research equipment (expressed in kilograms, stored as INT integers). Each scientist will have their specialization,
and each specialization will require taking specific research equipment – e.g., an astronomer will need a telescope
available. Equipment on the ship is not shared between scientists, meaning if there are two astronomers on a mission,
two telescopes must be packed. We do not specify the number of pieces of equipment – only the fact that the
specialization requires it. Passengers have the opportunity to take part in multiple missions, of course, only if they
do not overlap in time.

Within the system, there will be a waitlist - each passenger will have chosen a destination they want to fly to.
Passengers will be automatically assigned to a mission flying to that destination, according to an algorithm. The
assignment algorithm gives priority to passengers from the country carrying out the mission. Some countries are in
conflict with each other; the system prevents taking on board a passenger from a country with which the mission
implementer is in conflict. Scientists and tourists are assigned separately, by manually invoking a query. The
recommended order is scientists before tourists.

Scientists do not pay for their seat, only tourists do. Each mission will have its cost, a subsidy from the country, and
revenue per tourist. Based on this data, it will be possible to present financial data broken down by destination, the
country carrying out the mission, or the origin of the tourist.

# Stored Data

## Space Mission (mission)

- Start and end dates of the mission.
- Destination (celestial_body).
- Spaceship model (spaceship_model) used to carry out the mission.
- Country carrying out the mission.
- Revenue per tourist (scientists fly for free) - identical for each tourist.
- Subsidy from the country.
- Mission cost.

## Spaceship Model (spaceship_model)

- Name.
- Passenger seats - shared for scientists and tourists (integer).
- Space for equipment (kg) — stored as an integer.
- Passenger seats must be greater than zero.
- Payload capacity in kilograms must be greater than zero.
- Only spaceship_model information is stored. The number of ships of a given model is unlimited.

## Celestial Bodies (celestial_body)

- Name.
- Parent body – for a planet/asteroid it will be a star, for a moon it will be a planet. A star has no parent body. For
  simplicity, systems with more than one star are omitted.

## Scientists (scientist)

- Last name.
- First name.
- Specialization (specialization).
- University (university).
- A scientist is assigned to the country of their university.

## Tourists (tourist)

- Last name.
- First name.
- Nationality. For simplicity, it is assumed that everyone has exactly one nationality.

## Waitlists (one for scientists - scientist_waitlist and one for tourists - tourist_waitlist)

- Passenger.
- Destination.
- Date of entry on the list.
- Mission to which the passenger has been assigned from the waitlist (optional). If a mission has been assigned, that
  waitlist entry is considered fulfilled and will no longer be active.
- Serves as a waitlist (when no mission is assigned) and a list of mission passengers.

## Universities (university)

- Name.
- Country (country).

## Countries (country)

- Name.
- ISO 3166-1 alpha-3 code.
- Conflicts between countries (country_conflict, e.g., an American mission will not take a passenger from Russia on
  board). Conflicts are always bilateral.

## Scientific Specializations (specialization)

- Name.
- List of necessary research equipment (specialization_equipment). One type of research equipment can be used by many
  specializations. We do not specify the number of pieces – only the fact that the specialization requires it.

## Research Equipment (equipment)

- Name.
- Mass (in kg, integer).
- Only equipment model information is stored. The number of a given equipment is unlimited. We do not store the number
  of pieces – only which specializations require it.

# Advanced Operations

-- Implementation note regarding the database:

- The script creating the tables (`create_schema.sql`) retains PRIMARY KEY and CHECK.
- Data consistency (e.g., custom business rules) will be implemented in the application logic.

## Automatically Add Scientists to Mission

- Adds scientists as long as there is room for them.
- Skips scientists from universities of conflicted countries.
- The priority of selecting a scientist, in order from the most important criterion, is determined as:
    - The country of the university where the scientist is employed is the country carrying out the mission.
    - Date of entry on the waitlist.
- There is no option to skip the queue. Meaning, if there is 10 kg of payload capacity left on the ship, the first
  scientist in the queue needs to take equipment weighing 20 kg, and the second one weighing 10 kg, neither of them will
  fly.

## Automatically Add Tourists to Mission

- Adds tourists as long as there is room for them.
- Skips tourists from conflicted countries.
- The priority of selecting a tourist, in order from the most important criterion, is determined as:
    - The tourist has the nationality of the country carrying out the mission.
    - Date of entry on the waitlist.

## Revenue Analysis

- Broken down by destination, country carrying out the mission, or tourist origin.

## Check Capacity Utilization on Ships

