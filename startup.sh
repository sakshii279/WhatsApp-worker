#!/bin/bash

# Start WhatsApp worker on port 8000 (main port)
cd /home/site/wwwroot
gunicorn worker:app --workers 1 --bind 0.0.0.0:8000 --timeout 120
