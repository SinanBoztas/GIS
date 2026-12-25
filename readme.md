# GMT 352 — Urban Air Quality & Microclimate Monitoring System (UAQ-MMS)

**Course:** GMT 352 — Geographical Information Systems  
**Institution:** Hacettepe University, Department of Geomatics Engineering  
**Instructor:** Dr. Berk Anbaroğlu  
**Student:** Sinan Boztaş (2230674017)  
**Repository:** [https://github.com/SinanBoztas/GIS](https://github.com/SinanBoztas/GIS)

---

## Project Overview
This repository contains the requirements documentation, spatial database schema, synthetic dataset generation script (200+ records per core table), and analytical PostGIS queries for the **Urban Air Quality & Microclimate Monitoring System (Ankara Case Study)**.

The system supports:
- **Primary — UN SDG 11.6.2:** *Annual mean levels of fine particulate matter (PM2.5 and PM10) in cities, population weighted.*
- **Secondary — UN SDG 13.1:** *Strengthening resilience and adaptive capacity to climate-related hazards.*

## Repository Structure
```text
├── README.md
├── database_schema.sql        # PostGIS schema (6 tables, constraints, GiST spatial indexes)
├── core_data_script.sql       # Automated generation of 200+ records per core table
├── sql_queries.sql            # 5 analytical spatial SQL queries supporting stakeholder use-cases
└── docs/
    ├── requirements_phase1.md # W1: Problem definition, SDGs, Scopus paper, legal/ethical, actors
    └── requirements_phase2.md # W2: Mini-world rules, FR/NFR, entities & UML diagrams summary
```

## Database Schema Summary
The relational model consists of **6 core tables** normalized in 3NF with PostGIS geometry columns (`EPSG:4326`) and **GiST** spatial indexes:
- `zone` (`Polygon`) — Neighborhood & land-use boundaries with population counts
- `station` (`Point`) — Regulatory reference stations and IoT micro-sensors
- `measurement` (`Tabular`) — Time-stamped PM2.5, PM10, NO2, temperature, and humidity readings
- `satellite_grid` (`Polygon`) — Copernicus Sentinel-5P style tropospheric NO2 & LST cells
- `citizen_report` (`Point`) — Anonymized geo-tagged smoke/odor incident reports
- `alert` (`Tabular`) — Threshold-triggered warning records linked to measurements and zones

## Quick Start (PostgreSQL / PostGIS)
```bash
createdb uaq_mms
psql -d uaq_mms -f database_schema.sql
psql -d uaq_mms -f core_data_script.sql
psql -d uaq_mms -f sql_queries.sql
```

## Project Milestones
- **W1:** GitHub repository active, UN SDGs investigated, problem definition & legal/ethical aspects ready (`docs/requirements_phase1.md`).
- **W2:** Functional & non-functional requirements, ER & UML diagrams summary ready (`docs/requirements_phase2.md`).
- **W3:** PostGIS database realisation (200+ records per table) & 5 spatial SQL queries ready.
- **Final:** Report submitted via Hacettepe *hadi* platform.