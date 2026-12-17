import os

import psycopg
from psycopg.rows import dict_row


def conectar():
    configuracion = {
        "host": os.getenv("DB_HOST", "localhost"),
        "port": os.getenv("DB_PORT", "5432"),
        "dbname": os.getenv("DB_NAME", "poc_fichas_equipo_07"),
        "user": os.getenv("DB_USER", "poc_user"),
        "connect_timeout": 3,
        "application_name": "poc_fichas_equipo_07",
    }
    if os.getenv("DB_PASSWORD"):
        configuracion["password"] = os.environ["DB_PASSWORD"]
    return psycopg.connect(**configuracion, row_factory=dict_row)
