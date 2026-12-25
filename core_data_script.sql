-- Automated synthetic data seeding (Ankara bounding box)
-- Generates >= 200 rows per core table for GMT 352 requirements

INSERT INTO zone (zone_name, district_name, land_use_type, population, geom)
SELECT
    'Zone_' || g,
    (ARRAY['Çankaya','Keçiören','Mamak','Yenimahalle','Etimesgut'])[1 + (g % 5)],
    (ARRAY['RESIDENTIAL','COMMERCIAL','PARK','MIXED'])[1 + (g % 4)],
    5000 + (g * 120),
    ST_MakeEnvelope(
        32.70 + ((g % 15) * 0.015),
        39.85 + ((g / 15) * 0.012),
        32.715 + ((g % 15) * 0.015),
        39.862 + ((g / 15) * 0.012),
        4326
    )
FROM generate_series(1, 210) AS g;

INSERT INTO station (zone_id, station_code, station_type, status, geom)
SELECT
    1 + (g % 210),
    CASE WHEN g <= 6 THEN 'TR-ANK-REG-' || g ELSE 'ANK-IOT-' || g END,
    CASE WHEN g <= 6 THEN 'REGULATORY' ELSE 'IOT_NODE' END,
    'ACTIVE',
    ST_Centroid((SELECT geom FROM zone WHERE zone_id = 1 + (g % 210)))
FROM generate_series(1, 205) AS g;

INSERT INTO measurement (station_id, recorded_at, pm25_ug_m3, pm10_ug_m3, no2_ug_m3, temp_c, humidity_pct)
SELECT
    1 + (g % 205),
    TIMESTAMP '2026-01-01 08:00:00' + ((g % 180) || ' days')::interval,
    ROUND((8 + random() * 58)::numeric, 2),
    ROUND((15 + random() * 85)::numeric, 2),
    ROUND((12 + random() * 60)::numeric, 2),
    ROUND((-2 + random() * 34)::numeric, 2),
    ROUND((25 + random() * 60)::numeric, 2)
FROM generate_series(1, 1200) AS g;

INSERT INTO satellite_grid (zone_id, acquisition_date, no2_tropospheric, lst_celsius, geom)
SELECT
    1 + (g % 210),
    DATE '2026-01-01' + (g % 180),
    ROUND((20 + random() * 90)::numeric, 3),
    ROUND((5 + random() * 32)::numeric, 2),
    (SELECT geom FROM zone WHERE zone_id = 1 + (g % 210))
FROM generate_series(1, 220) AS g;

INSERT INTO citizen_report (zone_id, category, severity, reported_at, geom)
SELECT
    1 + (g % 210),
    (ARRAY['SMOKE','ODOR','DUST','EXHAUST'])[1 + (g % 4)],
    (ARRAY['LOW','MEDIUM','HIGH'])[1 + (g % 3)],
    TIMESTAMP '2026-01-01 10:00:00' + ((g % 180) || ' days')::interval,
    ST_Centroid((SELECT geom FROM zone WHERE zone_id = 1 + (g % 210)))
FROM generate_series(1, 215) AS g;

INSERT INTO alert (measurement_id, zone_id, severity_level, threshold_val, status)
SELECT
    m.measurement_id,
    s.zone_id,
    CASE WHEN m.pm25_ug_m3 > 50 THEN 'CRITICAL'
         WHEN m.pm25_ug_m3 > 35 THEN 'HIGH'
         ELSE 'MODERATE' END,
    15.00,
    'PENDING'
FROM measurement m
JOIN station s ON s.station_id = m.station_id
WHERE m.pm25_ug_m3 > 15
LIMIT 205;