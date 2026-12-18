-- Практическое задание, 2 модуль. Демо-база «Авиаперевозки» (схема bookings).
-- Итоговый запрос, результат которого выгружен в pgadmin.csv.

SET TIME ZONE 'UTC';

SELECT
    r.route_no,
    r.departure_airport,
    r.arrival_airport,
    a.airport_name->>'ru' AS departure_airport_name,
    f.actual_arrival
FROM bookings.flights AS f
JOIN bookings.routes AS r
    ON r.route_no = f.route_no
JOIN bookings.airports_data AS a
    ON a.airport_code = r.departure_airport
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
