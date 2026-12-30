#!/usr/bin/env bash
# usage: quiet.sh <step-name> <command...>
#
# The logs of this repository are public and the source being built is not:
# compiler and test output quotes it. So a step's output goes to a file, and the
# public log says only whether it passed.
set -euo pipefail
name=$1
shift
mkdir -p "$RUNNER_TEMP/logs"
if "$@" >"$RUNNER_TEMP/logs/$name.log" 2>&1; then
  echo "$name: ok"
else
  status=$?
  echo "::error::$name failed (exit $status). Its output is in the encrypted log artifact (see README)."
  exit "$status"
fi
