# Docker configuration

These helpers are based on [Superset 6.1.0](https://github.com/apache/superset/tree/6.1.0/docker).
The root Compose files use the packaged image because this repository does not
include the upstream application and frontend sources.

Set environment overrides in `.env-local` (git ignored). Google OAuth reads
`GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, and `AUTH_DOMAIN`. Python overrides
can be placed in `pythonpath_dev/superset_config_docker.py` (git ignored).
`SUPERSET_ADMIN_PASSWORD` overrides upstream's `ADMIN_PASSWORD` during init.

Add custom drivers to `requirements-local.txt`. Bootstrap prefers `uv` when
available and falls back to `pip`. Runtime packages are installed under
`$SUPERSET_HOME/python-deps`, with the directory added to `PYTHONPATH` and its
`bin` directory added to `PATH`. `PIP_TARGET` overrides the directory. This works
as the Superset user without writing to the root-owned `/app/.venv`.

`docker-init.sh` sources bootstrap before migrations so its processes inherit
these paths. `entrypoints/docker-ci.sh` does the same for init. Legacy
`docker-ci.sh` and `run-server.sh` paths are retained for existing consumers.

The inherited PostgreSQL, Celery, cache, and logging settings follow upstream
6.1.0. The fork's Google OAuth registration and JavaScript controls remain in
`pythonpath_dev/superset_config.py`.
