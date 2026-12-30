# Netflix Hits

Analysis of Netflix weekly Top 10 charts across 94 countries since 2021.

**Tech stack:** Python, pandas, PostgreSQL, Docker

**Data:** [Netflix Top 10](https://www.netflix.com/tudum/top10)

Top 10 TV shows in Ukraine, week ending December 27, 2026:

![Top 10 TV shows in Ukraine](ukraine_top10.png)

## Getting started

Create a `.env` file:

```
POSTGRES_USER=netflix_user
POSTGRES_PASSWORD=your_password
POSTGRES_DB=netflix
```

Run in PowerShell:

```powershell
py -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
docker compose up -d
docker compose cp sql/01_create_raw_netflix.sql db:/tmp/create.sql
docker compose exec db psql -U netflix_user -d netflix -f /tmp/create.sql
.venv\Scripts\python src/load_netflix.py
```
