#!/usr/bin/env bash
set +x
set -euo pipefail
umask 077
: "${GCP_SERVICE_ACCOUNT_JSON:?Add the setup secret GCP_SERVICE_ACCOUNT_JSON}"
command -v gcloud >/dev/null || { echo 'Google Cloud CLI is required'; exit 1; }
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export CLOUDSDK_CONFIG="$work/config"
export CLOUDSDK_CORE_DISABLE_PROMPTS=1
printf '%s' "$GCP_SERVICE_ACCOUNT_JSON" > "$work/key.json"
unset GCP_SERVICE_ACCOUNT_JSON
project=$(python3 - "$work/key.json" <<'PY'
import json,sys
with open(sys.argv[1]) as f:
    data=json.load(f)
if data.get('type') != 'service_account' or not data.get('project_id'):
    raise SystemExit('Expected service account JSON with project_id')
print(data['project_id'])
PY
)
gcloud auth activate-service-account --key-file="$work/key.json" --quiet >/dev/null
rm -f -- "$work/key.json"
gcloud auth print-access-token >/dev/null
printf 'Authentication: OK\n'
gcloud projects describe "$project" --format='value(lifecycleState)' || echo 'Project read unavailable'
gcloud compute instances list --project="$project" --format='value(status)' || echo 'Compute read unavailable'
gcloud billing projects describe "$project" --format='value(billingEnabled)' || echo 'Billing read unavailable'
printf 'Read-only diagnostic finished; temporary credentials removed on exit.\n'
