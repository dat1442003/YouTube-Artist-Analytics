# PostgreSQL Docker for dbt

## Start PostgreSQL

From the project root:

```bash
docker compose up -d
```

Wait for the container to be healthy (database and schemas are created on first run), then run dbt from the dbt project folder:

```bash
cd dbt_youtube
dbt debug
dbt seed
dbt run
```

## Connection (for `~/.dbt/profiles.yml`)

Use this in your dbt profile when using the Docker Postgres:

| Setting   | Value        |
|----------|--------------|
| type     | postgres     |
| host     | localhost    |
| port     | 5432         |
| user     | postgres     |
| password | postgres     |
| dbname   | youtube_dw   |

Example `profiles.yml`:

```yaml
dbt_youtube:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      port: 5432
      user: postgres
      password: "123456"
      dbname: youtube_dw
      schema: public
      threads: 4
```

## Stop

```bash
docker compose down
```

Data is kept in the `postgres_data` volume. To remove it as well:

```bash
docker compose down -v
```
