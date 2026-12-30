#!/usr/bin/env bash
# usage: quiet.sh <step-name> <command...>
# Keeps output out of the public log, where it would quote private source.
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
