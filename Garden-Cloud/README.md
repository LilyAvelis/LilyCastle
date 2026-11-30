# Garden Cloud

Independent cloud infrastructure experiment. Historical castle files are not operational instructions. Do not execute legacy scripts or workflows.

## Codex environment
Select LilyAvelis/LilyCastle, branch garden-cloud. Use a dedicated least-privilege GCP service account (project viewer and billing viewer only where necessary). Prefer short-lived credentials or federation. Never commit credentials, print them, put them in environment variables visible to the agent, or persist setup secrets into cached workspaces. Repository is public.

If using a JSON service-account key for the initial diagnostic, add it as a Codex setup secret named GCP_SERVICE_ACCOUNT_JSON. In the environment setup script, run `bash Garden-Cloud/check-gcp.sh`. The diagnostic uses a temporary private gcloud configuration, removes it on exit, and does not create resources. Review setup output privately. It does not expose credentials to the agent phase. If gcloud is missing, install Google Cloud CLI from Google's official documentation before running. Requires network access to Google APIs during setup.

No resource creation, billing changes, IAM changes, or deployment until a separate user-approved plan. Do not copy diagnostic account details to this public repository.
