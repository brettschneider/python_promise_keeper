#!/bin/bash

export PYTHONDONTWRITEBYTECODE=1
rm -r .coverage 2> /dev/null
uv run pytest --cov=. --junitxml=test_results.xml -v \
    && uv run coverage html \
    && uv run coverage xml
