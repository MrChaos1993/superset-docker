# Superset Docker deployment

Deployment files synced from [Apache Superset 6.1.0](https://github.com/apache/superset/tree/6.1.0).
This repository contains Docker helpers and configuration, rather than the full
Superset application source. Compose uses the official `apache/superset:6.1.0`
image; `TAG` can override its tag. The Dockerfile extends the same packaged image
and installs this fork's drivers without requiring a frontend source build.

Preserved customizations: Google OAuth, JavaScript controls, `trino`,
`clickhouse-connect`, `psycopg2-binary`, `authlib`, and
`SUPERSET_ADMIN_PASSWORD` (which takes precedence over `ADMIN_PASSWORD`).

Configure `docker/.env-local` and, when needed,
`docker/pythonpath_dev/superset_config_docker.py` before starting services.
The existing environment files are retained. PostgreSQL stays on version 15 so
this sync does not change the existing metadata volume's storage format.

```sh
docker compose -f docker-compose-non-dev.yml config --quiet
docker compose -f docker-compose-non-dev.yml up -d
```

Superset is available at http://localhost:8088 after initialization finishes.
For the development environment values, use `docker compose up -d` instead.
Both Compose files use packaged images, without mounts for absent application,
frontend, WebSocket, or test source trees. Back up the Superset metadata database
before starting a new Superset release: init runs `superset db upgrade`.

For a custom image with the extra drivers installed at build time:

```sh
docker build -t superset-custom:6.1.0 .
```

For Nomad, publish the updated helpers before replacing the Superset allocation.
Set both Superset task images in the job to `apache/superset:6.1.0` to use this
release. Updating these helper files alone does not upgrade the running app.
See [Docker configuration](docker/README.md) for the helper details.
