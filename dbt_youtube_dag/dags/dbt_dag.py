from datetime import datetime

from airflow import DAG
from airflow.operators.bash import BashOperator

DBT_PROJECT_DIR = "/opt/airflow/dbt/dbt_youtube"

with DAG(
    dag_id="dbt_youtube_pipeline",
    start_date=datetime(2026, 2, 20),
    schedule="@daily",  # or None if you want only manual runs
    catchup=False,
    tags=["dbt", "dbt_youtube"],
) as dag:

    dbt_seed = BashOperator(
        task_id="dbt_seed",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt seed",
    )

    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run",
    )

    dbt_snapshot = BashOperator(
        task_id="dbt_snapshot",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt snapshot",
    )

    dbt_seed >> dbt_run >> dbt_snapshot