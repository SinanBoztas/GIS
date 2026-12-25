-- Query 1: SDG 11.6.2 Population-Weighted Mean PM2.5 by District
SELECT z.district_name,
       ROUND(SUM(m.pm25_ug_m3 * z.population) / SUM(z.population), 2) AS pop_weighted_pm25
FROM zone z
JOIN station s ON ST_Contains(z.geom, s.geom)
JOIN measurement m ON s.station_id = m.station_id
WHERE m.recorded_at >= '2026-01-01'
GROUP BY z.district_name
ORDER BY pop_weighted_pm25 DESC;

-- Query 2: Nearest Monitoring Station to Citizen Smoke Reports (KNN)
SELECT r.report_id, r.category, s.station_code,
       ROUND(ST_Distance(r.geom::geography, s.geom::geography)::numeric, 1) AS dist_meters
FROM citizen_report r
CROSS JOIN LATERAL (
    SELECT station_code, geom FROM station
    ORDER BY r.geom <-> station.geom LIMIT 1
) s
ORDER BY dist_meters ASC LIMIT 10;

-- Query 3: Zones Exceeding WHO 24-Hour PM2.5 Guideline
SELECT z.zone_name, COUNT(a.alert_id) AS total_alerts,
       MAX(m.pm25_ug_m3) AS peak_pm25
FROM alert a
JOIN measurement m ON a.measurement_id = m.measurement_id
JOIN zone z ON a.zone_id = z.zone_id
WHERE a.severity_level IN ('HIGH', 'CRITICAL')
GROUP BY z.zone_name
HAVING COUNT(a.alert_id) >= 3
ORDER BY peak_pm25 DESC;

-- Query 4: Buffer Exposure Analysis Around Stations (1 km)
SELECT s.station_code, COUNT(r.report_id) AS reports_within_1km
FROM station s
LEFT JOIN citizen_report r
  ON ST_DWithin(s.geom::geography, r.geom::geography, 1000)
GROUP BY s.station_code
HAVING COUNT(r.report_id) > 0
ORDER BY reports_within_1km DESC;

-- Query 5: Ground Station vs. Satellite Grid NO2 Cross-Validation
SELECT z.district_name,
       ROUND(AVG(m.no2_ug_m3), 2) AS ground_no2,
       ROUND(AVG(g.no2_tropospheric), 2) AS sat_no2_index
FROM zone z
JOIN station s ON ST_Contains(z.geom, s.geom)
JOIN measurement m ON s.station_id = m.station_id
JOIN satellite_grid g ON ST_Intersects(z.geom, g.geom)
GROUP BY z.district_name;