#
# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements.  See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.
# The ASF licenses this file to You under the Apache License, Version 2.0
# (the "License"); you may not use this file except in compliance with
# the License.  You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# This repository contains deployment files; use the packaged upstream app.
ARG SUPERSET_VERSION=6.1.0
FROM apache/superset:${SUPERSET_VERSION}

USER root
COPY docker/requirements-local.txt /tmp/requirements-local.txt
RUN uv pip install --python /app/.venv/bin/python --no-cache-dir -r /tmp/requirements-local.txt
COPY --chown=superset:superset docker/ /app/docker/
ENV PYTHONPATH="/app/pythonpath:/app/docker/pythonpath_dev"
USER superset
CMD ["/app/docker/docker-bootstrap.sh", "app-gunicorn"]
