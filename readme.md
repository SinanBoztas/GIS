# GMT 352 — Urban Air Quality & Microclimate Monitoring System (UAQ-MMS)

**Course:** GMT 352 — Geographical Information Systems  
**Institution:** Hacettepe University, Department of Geomatics Engineering  
**Instructor:** Dr. Berk Anbaroğlu  
**Student:** Sinan Boztaş (2230674017)

## Project Overview
This repository contains the complete spatial database design, sample dataset generation scripts (200+ records per core table), analytical PostGIS queries, and final report for the **Urban Air Quality & Microclimate Monitoring System (Ankara Case Study)**.

The system supports **UN SDG 11.6.2** (*Annual mean levels of fine particulate matter in cities, population weighted*) and **SDG 13.1** (*Climate action & hazard resilience*).

## Repository Structure
```text
├── README.md
├── database/
│   ├── schema.sql        # PostGIS schema (6 tables, GiST spatial indexes)
│   ├── seed_data.sql     # Automated generation of 200+ records per table
│   └── queries.sql       # 5 spatial SQL queries supporting stakeholder use-cases
└── report/
    └── GMT352_Final_Report.pdf
```

## Quick Start (PostgreSQL / PostGIS)
```bash
createdb uaq_mms
psql -d uaq_mms -f database/schema.sql
psql -d uaq_mms -f database/seed_data.sql
psql -d uaq_mms -f database/queries.sql
```