#!/usr/bin/env bash
# Encrypt the step logs with LOG_PASSPHRASE so they can be uploaded as an
# artifact. Without a passphrase nothing is written: a plain log never leaves
# the runner.
set -euo pipefail
if [ -z "${LOG_PASSPHRASE:-}" ]; then
  echo "LOG_PASSPHRASE is not set: the logs are discarded with the runner."
  exit 0
fi
[ -d "$RUNNER_TEMP/logs" ] || exit 0
tar -C "$RUNNER_TEMP" -czf - logs |
  openssl enc -aes-256-cbc -pbkdf2 -iter 200000 -salt -pass env:LOG_PASSPHRASE -out logs.tar.gz.enc
