# Docker configuration

These helpers are based on [Superset 6.1.0](https://github.com/apache/superset/tree/6.1.0/docker).
The root Compose files use the packaged image because this repository does not
include the upstream application and frontend sources.

Set environment overrides in `.env-local` (git ignored). Login uses username
`admin` and the required `SUPERSET_ADMIN_PASSWORD` value. `ADMIN_PASSWORD` is
accepted as a fallback. Init creates this one account or updates its password
if it already exists; it does not seed test users. Self-registration is disabled.
Existing accounts are not deleted. Python overrides can be placed in
`pythonpath_dev/superset_config_docker.py` (git ignored).

Add custom drivers to `requirements-local.txt`. Bootstrap prefers `uv` when
available and falls back to `pip`. Runtime packages are installed under
`$SUPERSET_HOME/python-deps`, with the directory added to `PYTHONPATH` and its
`bin` directory added to `PATH`. `PIP_TARGET` overrides the directory. This works
as the Superset user without writing to the root-owned `/app/.venv`.

`docker-init.sh` sources bootstrap before migrations so its processes inherit
these paths. `entrypoints/docker-ci.sh` does the same for init. Legacy
`docker-ci.sh` and `run-server.sh` paths are retained for existing consumers.

The inherited PostgreSQL, Celery, cache, and logging settings follow upstream
6.1.0. The fork's local-login and JavaScript settings are configured in
`pythonpath_dev/superset_config.py`.
