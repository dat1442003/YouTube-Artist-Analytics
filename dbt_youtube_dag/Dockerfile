FROM apache/airflow:2.9.0-python3.11

USER airflow

# Install dbt with Postgres adapter
RUN pip install --no-cache-dir "dbt-postgres"

# dbt profiles for the Airflow user
RUN mkdir -p /opt/airflow/.dbt
COPY profiles.yml /opt/airflow/.dbt/profiles.yml

ENV AIRFLOW__CORE__LOAD_EXAMPLES=False
ENV DBT_PROFILES_DIR=/opt/airflow/.dbt