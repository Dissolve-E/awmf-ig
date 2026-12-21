#!/usr/bin/env bash
# Install SUSHI from a branch of the fork below and print the directory that
# contains the sushi command. The released SUSHI cannot build this guide:
# - FHIR/sushi#1671 (open): instances of profiles that use the contentReferenceProfile
#   extension, as the nested text sections do (rs-language-section-nested);
# - FHIR/sushi#1653 (merged, not released): a slice that constrains an extension
#   copied from its slicing entry keeps the extension's profile in the differential.
# The branch stays on a tested commit of the pull request and is moved by hand, so
# a rebase or a review change of the pull request does not change this build.
# Each run logs the commit it uses. Remove this script once a SUSHI release
# contains both changes. Until then the branch has to stay in the repository below.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
repository_url="https://github.com/glichtner/sushi"
branch="build/awmf-ig"

# An installation is kept per commit, so SUSHI is built again when the branch moves.
if ! commit="$(git ls-remote --exit-code "$repository_url" "refs/heads/$branch" | cut -f1)"; then
  echo "Cannot resolve the branch $branch of $repository_url" >&2
  exit 1
fi
install_dir="$repo_dir/input-cache/sushi/$commit"
bin_dir="$install_dir/bin"

if [[ ! -x "$bin_dir/sushi" ]]; then
  echo "Building SUSHI from $repository_url, branch $branch at $commit" >&2
  rm -rf "$install_dir"
  source_dir="$install_dir/source"
  git init --quiet "$source_dir"
  git -C "$source_dir" fetch --quiet --depth 1 "$repository_url" "$commit"
  git -C "$source_dir" checkout --quiet FETCH_HEAD
  # npm ci runs the prepare script, which builds dist/.
  (cd "$source_dir" && npm ci --no-audit --no-fund --loglevel=error >&2 &&
    npm prune --omit=dev --no-audit --no-fund --loglevel=error >&2)
  mkdir -p "$bin_dir"
  # Write the command last: its presence marks a complete installation.
  cat > "$bin_dir/sushi.tmp" <<'EOF'
#!/usr/bin/env bash
exec node "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/../source/dist/app.js" "$@"
EOF
  chmod +x "$bin_dir/sushi.tmp"
  mv "$bin_dir/sushi.tmp" "$bin_dir/sushi"
fi

echo "Using $("$bin_dir/sushi" --version | tail -n 1), built from $repository_url, branch $branch at $commit" >&2
echo "$bin_dir"
