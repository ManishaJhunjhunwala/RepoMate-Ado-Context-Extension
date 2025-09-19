# #!/bin/bash

# # --- Configurable values ---
# export INPUT_CONTEXTOUTPUT="repo.context.json"
# export INPUT_COMMITSTRATEGY="pull_request"   # change to "artifact" or "direct" for other flows

# # --- Fake ADO system variables (replace with real values for your org/repo) ---
# export BUILD_REPOSITORY_NAME="Repo-Mate"
# export BUILD_SOURCEVERSION="abc123commitsha"
# export BUILD_REPOSITORY_ID="00000000-0000-0000-0000-000000000000"
# export SYSTEM_COLLECTIONURI="https://dev.azure.com/Hackathon-2025-RM/"
# export SYSTEM_TEAMPROJECT="Hackathon-2025-RM"

# # ⚠️ IMPORTANT: If you want to test PR creation for real,
# # put a valid Personal Access Token (PAT) here.
# # For safe dry-run testing, leave as "dummy".
# export SYSTEM_ACCESSTOKEN="dummy"

# # --- Run your task ---
# echo "Running ContextGenerator locally..."
# node tasks/context-generator/index.js

#!/bin/bash
set -e

# to check if extension is valid, check with this command of tfx
# tfx extension isvalid --publisher repo-mate --extension-id context-agent-extension --version 0.0.1 --service-url https://marketplace.visualstudio.com/ --token <your PAT>

# --- Configurable values ---
export INPUT_CONTEXTOUTPUT="repo.context.json"
export INPUT_COMMITSTRATEGY="pull_request"   # can be: artifact | direct | pull_request

# --- Fake ADO system variables (for local testing) ---
export BUILD_REPOSITORY_NAME="Repo-Mate"
export BUILD_SOURCEVERSION="abc123sha"
export BUILD_REPOSITORY_ID="4c6c81ff-f263-4967-a6fa-f4a4b7c3595e"
export SYSTEM_COLLECTIONURI="https://dev.azure.com/Hackathon-2025-RM/"
export SYSTEM_TEAMPROJECT="Repo-Mate"

# --- Token handling ---
if [ -z "$SYSTEM_ACCESSTOKEN" ]; then
  if [ -z "$ADO_PAT" ]; then
    echo "⚠️  No SYSTEM_ACCESSTOKEN (pipeline) or ADO_PAT (local) found."
    echo "    For local testing, set your PAT like this:"
    echo "    export ADO_PAT=yourPATtoken"
    exit 1
  else
    echo "ℹ️  Using ADO_PAT for local testing."
    export SYSTEM_ACCESSTOKEN=$ADO_PAT
  fi
else
  echo "ℹ️  Using SYSTEM_ACCESSTOKEN from pipeline."
fi

# --- Run your task ---
echo "🚀 Running ContextGenerator locally..."
node tasks/context-generator/index.js
