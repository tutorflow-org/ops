#!/bin/sh
set -eu
alembic upgrade head
python - <<'PY'
import os
import psycopg

url = os.environ["DATABASE_URL"].replace("postgresql+psycopg:", "postgresql:", 1)
with psycopg.connect(url) as connection:
    connection.execute("REVOKE INSERT, UPDATE, DELETE ON alembic_version FROM app_runtime")
PY
