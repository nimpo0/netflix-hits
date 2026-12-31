import os

from dotenv import load_dotenv
from sqlalchemy import create_engine


def get_engine():
    """Create a database connection from the settings in .env."""
    load_dotenv()
    user = os.environ["POSTGRES_USER"]
    password = os.environ["POSTGRES_PASSWORD"]
    db = os.environ["POSTGRES_DB"]
    return create_engine(f"postgresql+psycopg2://{user}:{password}@localhost:5433/{db}")