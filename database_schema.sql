-- GMT 352 Final Project: Urban Air Quality & Microclimate Monitoring System
-- Student: Sinan Boztaş (2230674017)
CREATE EXTENSION IF NOT EXISTS postgis;

DROP TABLE IF EXISTS alert, citizen_report, satellite_grid, measurement, station, zone CASCADE;

CREATE TABLE zone (
    zone_id       SERIAL PRIMARY KEY,
    zone_name     VARCHAR(120) NOT NULL,
    district_name VARCHAR(80)  NOT NULL,
    land_use_type VARCHAR(40)  NOT NULL,
    population    INTEGER      NOT NULL CHECK (population > 0),
    geom          geometry(Polygon, 4326) NOT NULL
);

CREATE TABLE station (
    station_id   SERIAL PRIMARY KEY,
    zone_id      INTEGER NOT NULL REFERENCES zone(zone_id),
    station_code VARCHAR(40) UNIQUE NOT NULL,
    station_type VARCHAR(20) NOT NULL CHECK (station_type IN ('REGULATORY', 'IOT_NODE')),
    status       VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    geom         geometry(Point, 4326) NOT NULL
);

CREATE TABLE measurement (
    measurement_id SERIAL PRIMARY KEY,
    station_id     INTEGER NOT NULL REFERENCES station(station_id),
    recorded_at    TIMESTAMP NOT NULL,
    pm25_ug_m3     NUMERIC(6,2) NOT NULL CHECK (pm25_ug_m3 >= 0),
    pm10_ug_m3     NUMERIC(6,2) NOT NULL CHECK (pm10_ug_m3 >= 0),
    no2_ug_m3      NUMERIC(6,2) NOT NULL CHECK (no2_ug_m3 >= 0),
    temp_c         NUMERIC(5,2),
    humidity_pct   NUMERIC(5,2)
);

CREATE TABLE satellite_grid (
    grid_id          SERIAL PRIMARY KEY,
    zone_id          INTEGER NOT NULL REFERENCES zone(zone_id),
    acquisition_date DATE NOT NULL,
    no2_tropospheric NUMERIC(8,3) NOT NULL,
    lst_celsius      NUMERIC(5,2),
    geom             geometry(Polygon, 4326) NOT NULL
);

CREATE TABLE citizen_report (
    report_id   SERIAL PRIMARY KEY,
    zone_id     INTEGER NOT NULL REFERENCES zone(zone_id),
    category    VARCHAR(40) NOT NULL,
    severity    VARCHAR(20) NOT NULL,
    reported_at TIMESTAMP NOT NULL,
    geom        geometry(Point, 4326) NOT NULL
);

CREATE TABLE alert (
    alert_id       SERIAL PRIMARY KEY,
    measurement_id INTEGER NOT NULL REFERENCES measurement(measurement_id),
    zone_id        INTEGER NOT NULL REFERENCES zone(zone_id),
    severity_level VARCHAR(20) NOT NULL CHECK (severity_level IN ('MODERATE', 'HIGH', 'CRITICAL')),
    threshold_val  NUMERIC(6,2) NOT NULL,
    status         VARCHAR(20) NOT NULL DEFAULT 'PENDING'
);

CREATE INDEX idx_zone_geom ON zone USING GIST (geom);
CREATE INDEX idx_station_geom ON station USING GIST (geom);
CREATE INDEX idx_sat_grid_geom ON satellite_grid USING GIST (geom);
CREATE INDEX idx_report_geom ON citizen_report USING GIST (geom);