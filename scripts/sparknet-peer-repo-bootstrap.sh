#!/usr/bin/env bash
# Dry-run/default-safe peer-local repo bootstrap contract for SparkNet.
# Creates no repos/remotes/registries unless APPLY=1 and required args are set.
# Adapts Home 05_Knowledge/docs/agents/new-repo-procedure.md for peer-node:
# peer-local working folder/repo + master-hosted Gitea canonical remote/issues.
set -euo pipefail

usage() {
  cat <<'USAGE'
usage: sparknet-peer-repo-bootstrap.sh --name NAME --owner OWNER --path PATH [options]

Options:
  --name NAME          repo name
  --owner OWNER        Gitea/GitHub owner
  --path PATH          peer-local target path
  --spine full|minimal spine tier (default: full)
  --role ROLE          sparknet role label (default: peer)
  --gitea URL          master Gitea base URL (default: http://10.100.0.1:4230)
  --mirror-policy P    github-mirror|none (default: github-mirror)
  --apply              perform actions (default: dry-run, prints plan only)
  -h, --help           show help

Safety: default dry-run. No secrets accepted. No Gitea DB/data-volume sharding.
Master-hosted Gitea is canonical remote for push and issue tracking.
USAGE
}

NAME="" OWNER="" TARGET="" SPINE="full" ROLE="peer" GITEA="http://10.100.0.1:4230" MIRROR="github-mirror" APPLY=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --name) NAME="$2"; shift 2;;
    --owner) OWNER="$2"; shift 2;;
    --path) TARGET="$2"; shift 2;;
    --spine) SPINE="$2"; shift 2;;
    --role) ROLE="$2"; shift 2;;
    --gitea) GITEA="$2"; shift 2;;
    --mirror-policy) MIRROR="$2"; shift 2;;
    --apply) APPLY=1; shift;;
    -h|--help) usage; exit 0;;
    *) echo "unknown arg: $1" >&2; usage >&2; exit 2;;
  esac
done

[[ -n "$NAME" && -n "$OWNER" && -n "$TARGET" ]] || { usage >&2; exit 2; }
[[ "$SPINE" == "full" || "$SPINE" == "minimal" ]] || { echo "invalid --spine: $SPINE" >&2; exit 2; }
[[ "$MIRROR" == "github-mirror" || "$MIRROR" == "none" ]] || { echo "invalid --mirror-policy: $MIRROR" >&2; exit 2; }

cat <<PLAN
plan:
  mode: $( [[ $APPLY -eq 1 ]] && echo apply || echo dry-run )
  name: $NAME
  owner: $OWNER
  peer_local_path: $TARGET
  spine: $SPINE
  role: $ROLE
  master_gitea: $GITEA
  canonical_origin: ${GITEA%/}/${OWNER}/${NAME}.git
  mirror_policy: $MIRROR
  issue_tracking: master-gitea-canonical
  authority: no-master-wide-peer-account-authority
  safety:
    - overlay-only-master-gitea
    - no-secrets-in-git
    - no-gitea-db-sharding
    - no-authority-plane-mounts
PLAN

if [[ $APPLY -eq 0 ]]; then
  echo "dry-run: no files/repos/remotes created"
  exit 0
fi

echo "APPLY mode is reserved for G2 implementation with master-controlled credential flow; refusing to mutate in this draft slice." >&2
exit 3
