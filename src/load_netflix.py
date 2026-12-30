import os
from pathlib import Path

import pandas as pd
import requests
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

URL = "https://www.netflix.com/tudum/top10/data/all-weeks-countries.tsv"
FILE = Path("data/netflix_countries.tsv")
TABLE = "raw_netflix"


def download():
    if FILE.exists():
        print("File already exists, skipping download")
        return
    response = requests.get(URL, headers={"User-Agent": "Mozilla/5.0"}, timeout=120)
    response.raise_for_status()
    FILE.parent.mkdir(exist_ok=True)
    FILE.write_bytes(response.content)


def read_file():
    return pd.read_csv(FILE, sep="\t", dtype=str, keep_default_na=False)


def save(df):
    load_dotenv()
    user = os.environ["POSTGRES_USER"]
    password = os.environ["POSTGRES_PASSWORD"]
    db = os.environ["POSTGRES_DB"]
    engine = create_engine(f"postgresql+psycopg2://{user}:{password}@localhost:5433/{db}")

    with engine.begin() as conn:
        conn.execute(text(f"TRUNCATE TABLE {TABLE}"))
        df.to_sql(TABLE, conn, if_exists="append", index=False, chunksize=5000, method="multi")


if __name__ == "__main__":
    download()
    data = read_file()
    save(data)
    print(f"Rows loaded: {len(data)}")