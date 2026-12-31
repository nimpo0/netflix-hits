import csv
import io
from pathlib import Path

import pandas as pd
import requests

from db import get_engine

BASE_URL = "https://datasets.imdbws.com/"
DATA_DIR = Path("data")
CHUNK_SIZE = 500_000
TITLE_TYPES = ["movie", "tvMovie", "tvSpecial", "tvSeries", "tvMiniSeries"]


def download(name):
    """Download a file in small pieces unless it is already in the data folder."""
    path = DATA_DIR / name
    if path.exists():
        print(f"{name} already exists, skipping download")
        return path
    print(f"Downloading {name}...")
    DATA_DIR.mkdir(exist_ok=True)
    temp_path = DATA_DIR / f"{name}.part"
    with requests.get(BASE_URL + name, stream=True, timeout=120) as response:
        response.raise_for_status()
        with open(temp_path, "wb") as file:
            for piece in response.iter_content(chunk_size=1024 * 1024):
                file.write(piece)
    temp_path.replace(path)
    return path


def read_chunks(path):
    """Read a large file in chunks. Quotes in IMDb files are ordinary characters."""
    return pd.read_csv(
        path,
        sep="\t",
        dtype=str,
        keep_default_na=False,
        quoting=csv.QUOTE_NONE,
        chunksize=CHUNK_SIZE,
    )


def copy_to_table(cursor, df, table):
    """Send a chunk to PostgreSQL with COPY, which is much faster than INSERT."""
    buffer = io.StringIO()
    df.to_csv(buffer, index=False, header=False, lineterminator="\n")
    buffer.seek(0)
    cursor.copy_expert(f"COPY {table} FROM STDIN WITH (FORMAT csv)", buffer)


def load(path, table, title_types=None):
    """Reload one table inside a single transaction."""
    rows = 0
    connection = get_engine().raw_connection()
    try:
        cursor = connection.cursor()
        cursor.execute(f"TRUNCATE TABLE {table}")
        for chunk in read_chunks(path):
            if title_types:
                chunk = chunk[chunk["titleType"].isin(title_types)]
            copy_to_table(cursor, chunk, table)
            rows += len(chunk)
            print(f"{table}: {rows} rows")
        connection.commit()
    finally:
        connection.close()


if __name__ == "__main__":
    titles = download("title.basics.tsv.gz")
    ratings = download("title.ratings.tsv.gz")
    load(titles, "raw_imdb_titles", TITLE_TYPES)
    load(ratings, "raw_imdb_ratings")