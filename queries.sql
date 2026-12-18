-- 1. Аэропорты Москвы.
SELECT *
FROM bookings.airports_data
WHERE city->>'ru' = 'Москва';

-- 2. В примере указан Aerobus, в текущем дампе — Airbus.
SELECT *
FROM bookings.airplanes_data
WHERE model->>'en' LIKE 'Airbus%'
   OR model->>'en' LIKE 'Aerobus%'
ORDER BY range;

-- 3. Последние 20 строк для выгрузки в pgadmin.csv.
-- Как в задании, соединяем по номеру маршрута и сохраняем все его версии.
SET TIME ZONE 'UTC';

SELECT
    r.route_no,
    r.departure_airport,
    r.arrival_airport,
    a.airport_name->>'ru' AS departure_airport_name,
    f.actual_arrival
FROM bookings.flights AS f
JOIN bookings.routes AS r ON r.route_no = f.route_no
JOIN bookings.airports_data AS a ON a.airport_code = r.departure_airport
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
