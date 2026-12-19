#!/bin/bash

# Start WhatsApp worker on port 8000 (main port)
cd /home/site/wwwroot

# Oryx creates antenv during deployment when SCM_DO_BUILD_DURING_DEPLOYMENT is
# enabled. Keep a guarded fallback for deployments where the build step was
# skipped, and always run the worker with the environment containing the
# pinned requirements.
if [ -x /home/site/wwwroot/antenv/bin/python ]; then
    PYTHON=/home/site/wwwroot/antenv/bin/python
else
    PYTHON=python
fi

"$PYTHON" -c 'import azure.servicebus' || {
    "$PYTHON" -m pip install --disable-pip-version-check --no-cache-dir -r requirements.txt
}

exec "$PYTHON" -m gunicorn worker:app --workers 1 --bind 0.0.0.0:8000 --timeout 120
