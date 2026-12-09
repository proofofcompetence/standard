#!/bin/sh
# Build one zip that holds every reference skill, ready to unpack into an
# agent's skills directory (for example .claude/skills/ or .agents/skills/).
#
# Usage: scripts/build-skills-zip.sh [output.zip]
# Default output: dist/proof-of-competence-skills.zip
#
# The website build and `mise run release` both call this script, so the
# archive has a single definition.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-"$root/dist/proof-of-competence-skills.zip"}
case "$out" in
  /*) ;;
  *) out="$PWD/$out" ;;
esac

version=$(tr -d '[:space:]' < "$root/VERSION")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# Each skill is stored under its skill name: skills/v1/<dir> -> poc-<dir>.
for dir in "$root"/skills/v1/*/; do
  name=$(basename "$dir")
  cp -R "$dir" "$tmp/poc-$name"
done

cat > "$tmp/README.txt" <<README
Proof of Competence reference skills, version $version
https://proofofcompetence.org/skills

Each folder is one skill. Copy the folders into the skills directory of
your agent, for example .claude/skills/ or .agents/skills/, or paste the
text of a SKILL.md into any AI assistant.

  poc-competencies-author   for candidates: write and check your file
  poc-credibility-audit     for reviewers: can this material be trusted?
  poc-competence-rubric     for reviewers: how capable is this person?
README

mkdir -p "$(dirname "$out")"
rm -f "$out"
(cd "$tmp" && zip -qrX "$out" .)
echo "built $out (version $version)"
