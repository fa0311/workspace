#!/bin/sh
# Upload images to GitHub and print one Markdown image line per file.
# usage: upload.sh <owner/repo> <pr number> <file>[#alt text]...
#
# gh uploads attachments only as part of a comment or a PR body, so this posts
# a temporary comment on the PR, reads the URLs back and deletes the comment.
# The uploaded images stay available after the comment is gone.
set -eu
repo=$1
pr=$2
shift 2

for file in "$@"; do
  set -- "$@" --attach "$file"
  shift
done

url=$(gh pr comment "$pr" -R "$repo" --body "Uploading screenshots" "$@")
id=${url##*-}
gh api "repos/$repo/issues/comments/$id" -q .body | grep '^!\['
gh api -X DELETE "repos/$repo/issues/comments/$id"
