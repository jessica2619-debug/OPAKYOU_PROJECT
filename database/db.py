import os
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url
import streamlit as st

DB_USER = "root"
DB_PASSWORD = ""
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "opakyou_db"

def get_database_url():
    database_url = os.getenv("DATABASE_URL")

    if database_url:
        url = make_url(database_url)

        if url.drivername == "mysql":
            url = url.set(drivername="mysql+pymysql")

        return url.render_as_string(hide_password=False)

    return (
        f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}"
        f"@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    )

@st.cache_resource
def get_engine():
    return create_engine(
        get_database_url(),
        pool_pre_ping=True,
        pool_recycle=280
    )

def test_connection():
    try:
        engine = get_engine()
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))
        return True, "Database berhasil terhubung."
    except Exception as error:
        return False, str(error)
