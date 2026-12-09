#!/usr/bin/env bash
#
# Pin current dependencies versions.
#
unset CONDA_PREFIX  # if conda is installed, it will mess with the virtual env

START_TIME=$(date +%s)

uv pip compile requirements.in --universal --python-version 3.10 --output-file=requirements.txt
REQS_TIME=$(date +%s)

uv pip compile requirements.dev.in --universal --python-version 3.10 --output-file=requirements.dev.txt

END_TIME=$(date +%s)

echo "Req‘s compilation time: $((REQS_TIME - $START_TIME)) seconds"
echo "Req‘s dev compilation time: $((END_TIME - REQS_TIME)) seconds"
echo "Total execution time: $((END_TIME - $START_TIME)) seconds"

# do not pin dependencies in the package
scripts/include_pyproject_requirements.py requirements.in
