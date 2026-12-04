#!/usr/bin/env bash
# Usage: status.sh [days]  (default 14)
# Prints open issues, open PRs and failing latest Actions runs for the repos this workspace covers.
set -euo pipefail
days="${1:-14}"
root="$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
since="$(date -u -d "-${days} days" +%Y-%m-%dT%H:%M:%SZ)"

repos() {
  echo fa0311/workspace
  git -C "$root" config -f .gitmodules --get-regexp '\.url$' | awk '{print $2}' \
    | sed -E 's#^https://github.com/##; s#\.git$##' \
    | grep -vE '/(twitter-workspace|better-tokuly|DMMGamePlayerFastLauncher)$'
}

repos | while read -r r; do
  # A repo with issues disabled (or any other gh error) yields no rows instead of aborting the loop.
  gh issue list -R "$r" --state open --limit 100 --json number,title,updatedAt,author \
    2>/dev/null | jq -r --arg r "$r" '.[] | "ISSUE\t\(.updatedAt[:10])\t\($r)#\(.number)\t\(.author.login)\t\(.title)"' || true
  gh pr list -R "$r" --state open --limit 100 --json number,title,updatedAt,author \
    2>/dev/null | jq -r --arg r "$r" '.[] | "PR\t\(.updatedAt[:10])\t\($r)#\(.number)\t\(.author.login)\t\(.title)"' || true
  gh run list -R "$r" --limit 50 --json workflowName,headBranch,conclusion,status,createdAt,url \
    2>/dev/null | jq -r --arg r "$r" --arg since "$since" '
        group_by(.workflowName + "\u0000" + .headBranch)[] | max_by(.createdAt)
        | select(.createdAt > $since and .status == "completed" and (.conclusion | IN("success","skipped","neutral") | not))
        | "RUN\t\(.createdAt[:10])\t\($r)\t\(.workflowName) @ \(.headBranch): \(.conclusion)\t\(.url)"' || true
done | sort -t$'\t' -k1,1 -k2,2r
