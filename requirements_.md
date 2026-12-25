# Requirements Document — Phase I (W1)

**Project:** Urban Air Quality & Microclimate Monitoring System (UAQ-MMS)  
**Course:** GMT 352 — Geographical Information Systems  
**Institution:** Hacettepe University, Department of Geomatics Engineering  
**Student:** Sinan Boztaş (2230674017)  
**GitHub Repository:** https://github.com/SinanBoztas/GIS

---

## 1. Problem Definition
Rapid urbanization in Ankara, Türkiye has increased air pollution episodes (PM2.5, PM10, NO2) and localized Urban Heat Island (UHI) effects. Existing national monitoring stations provide accurate time-series measurements, but their sparse spatial coverage leaves micro-scale exposure differences across neighborhoods unobserved. This project designs a PostgreSQL/PostGIS geospatial database system that integrates ground stations, land-use zones, satellite grids, and citizen reports.

## 2. UN Sustainable Development Goals (SDG) Linkage
- **Primary — SDG 11 (Target 11.6, Indicator 11.6.2):** *Annual mean levels of fine particulate matter (PM2.5 and PM10) in cities (population weighted).*
  - *Measurement Contribution:* Spatial SQL joins aggregate station measurements per neighborhood polygon and weight them by residential population.
- **Secondary — SDG 13 (Target 13.1):** Strengthening climate-related hazard resilience by tracking localized temperature anomalies and air quality alerts.

## 3. Literature Review (Scopus Integration)
- **Paper:** Hasenfratz, D., et al. (2015). *Deriving high-resolution urban air pollution maps using mobile sensor nodes.* Pervasive and Mobile Computing, 16, 268–285. (Scopus Indexed).
- **Applied Design Decisions:**
  1. Separating static sensor metadata (`station_type`: `REGULATORY` vs. `IOT_NODE`) from time-series measurements.
  2. Avoiding geometry duplication to optimize GiST spatial indexing.
  3. Incorporating land-use context (`zone`) and satellite data (`satellite_grid`) for multi-source validation.

## 4. Legal & Ethical Requirements
- **KVKK (Law No. 6698) & GDPR Principles:** Citizen incident reports (`citizen_report`) must not store raw personal identities or exact home addresses; only anonymized references and spatially valid coordinates are stored.
- **Spatial Standards (INSPIRE & TUCBS):** Explicit CRS metadata is required (`EPSG:4326` for interoperability, geography/metric casting for accurate distances in Ankara).
- **Transparency & Ethics:** Every alert (`alert`) tracks the originating `measurement_id` and station type so decision-makers can verify whether an alert came from a certified regulatory station or an unverified sensor.

## 5. Stakeholders (Actors)
| Stakeholder | Role | System Usage |
| :--- | :--- | :--- |
| **Municipal Planner / GIS Analyst** | Decision-Maker | Computes SDG 11.6.2 metrics and identifies pollution hotspots. |
| **Environmental Engineer** | Quality & Alert Manager | Validates alerts, monitors calibration, compares ground vs. satellite data. |
| **System Administrator** | Database Custodian | Maintains PostGIS schema, GiST indexes, and ETL pipelines. |
| **Citizen / Public User** | Consumer & Contributor | Views neighborhood air quality and submits anonymized smoke/odor reports. |