# Requirements Document — Phase II (W2)

**Project:** Urban Air Quality & Microclimate Monitoring System (UAQ-MMS)  
**Course:** GMT 352 — Geographical Information Systems  
**Student:** Sinan Boztaş (2230674017)  
**GitHub Repository:** https://github.com/SinanBoztas/GIS

---

## 1. Mini-World Rules & Constraints
- The study area covers key districts of **Ankara Metropolitan Municipality** (Çankaya, Keçiören, Mamak, Yenimahalle, Etimesgut).
- Every `zone` (neighborhood/land-use polygon) must have a positive `population` value (`population > 0`).
- Every `station` must belong to a valid `zone` and be classified as either `REGULATORY` or `IOT_NODE`.
- Pollutant concentrations (`pm25_ug_m3`, `pm10_ug_m3`, `no2_ug_m3`) cannot be negative.
- Alerts are automatically linked to both the triggering `measurement` and the affected `zone`.

## 2. Functional Requirements (FR)
- **FR-1 (Spatial Data Storage):** The system shall store polygons (`zone`, `satellite_grid`) and points (`station`, `citizen_report`) using PostGIS geometry types in `EPSG:4326`.
- **FR-2 (Sensor & Measurement Ingestion):** The system shall record time-stamped PM2.5, PM10, NO2, temperature, and humidity readings linked to stations.
- **FR-3 (Automated Alerting):** The system shall generate `alert` records (`MODERATE`, `HIGH`, `CRITICAL`) whenever PM2.5 exceeds WHO 24-hour guideline thresholds (`> 15 ug/m3`).
- **FR-4 (SDG 11.6.2 Calculation):** The system shall compute population-weighted mean PM2.5 values per district via spatial joins (`ST_Contains`).
- **FR-5 (Nearest-Neighbor Validation):** The system shall match citizen smoke/odor reports to the closest monitoring station using KNN spatial queries (`<->`).
- **FR-6 (Multi-Source Cross-Validation):** The system shall compare ground-level NO2 readings against satellite tropospheric NO2 grids using `ST_Intersects`.

## 3. Non-Functional Requirements (NFR)
- **NFR-1 (Performance):** All geometry columns (`geom`) shall be indexed using **GiST** indexes to accelerate spatial joins and buffer queries.
- **NFR-2 (Scalability):** The database design shall support at least 200+ records per core table and scale seamlessly to hourly city-wide sensor streams.
- **NFR-3 (Data Integrity):** Third Normal Form (3NF) and foreign key constraints shall enforce referential integrity across all 6 tables.
- **NFR-4 (Privacy Compliance):** No personally identifiable information (PII) shall be stored in analytical spatial tables.

## 4. Database Entities & Diagrams Summary
- **Core Entities (6):** `zone`, `station`, `measurement`, `satellite_grid`, `citizen_report`, `alert`.
- **Supporting UML Diagrams:**
  1. **Use-Case Diagram:** Defines actor interactions for Citizen, Environmental Engineer, GIS Planner, and System Admin.
  2. **Class Diagram:** Models `SpatialEntity` inheritance (`Station`, `Zone`) and associations with `Measurement` and `Alert`.
  3. **State-Machine Diagram:** Tracks the lifecycle of an `Alert` (*Monitoring → Pending Review → Active Advisory / False Alarm → Resolved*).