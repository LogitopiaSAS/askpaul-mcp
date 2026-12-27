#!/usr/bin/env bash
# Pin both tools, the registry release certificate and its GitHub OIDC issuer.
# Run in a clean Linux x86_64 runner. No credentials are needed to validate.
set -euo pipefail

readonly version=v1.8.44
readonly cosign_version=v3.1.7
readonly archive=mcp-publisher_linux_amd64.tar.gz
readonly bundle="${archive}.sigstore.json"
readonly registry=https://github.com/modelcontextprotocol/registry
readonly release="${registry}/releases/download/${version}"
tools_dir="$(mktemp -d)"
readonly tools_dir
test -d "$tools_dir"
trap 'rm -f -- "$tools_dir/cosign" "$tools_dir/$archive" "$tools_dir/$bundle" "$tools_dir/mcp-publisher"; rmdir -- "$tools_dir"' EXIT

download() {
  curl --proto '=https' --proto-redir '=https' --fail --location --silent --show-error \
    --retry 3 --max-time 120 --output "$2" "$1"
}

(
  cd "$tools_dir"
  download "https://github.com/sigstore/cosign/releases/download/${cosign_version}/cosign-linux-amd64" cosign
  download "${release}/${archive}" "$archive"
  download "${release}/${bundle}" "$bundle"

  sha256sum --strict --check <<'DIGESTS'
51c91de4d1a42872db0067b48518175e8cb08f6c1d53c21bdc8cb1c552f53afe  cosign
960236525986bbca8621766bee374a4c10c991293656c4350490ec87633acc0d  mcp-publisher_linux_amd64.tar.gz
d43a3933ea1714e9ad6ec007403ea6cb0875bc0fe0b7bfbdb2bd062889011437  mcp-publisher_linux_amd64.tar.gz.sigstore.json
DIGESTS

  chmod 700 cosign
  ./cosign verify-blob \
    --certificate-identity "${registry}/.github/workflows/release.yml@refs/tags/${version}" \
    --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
    --bundle "$bundle" "$archive"

  tar -xzf "$archive" mcp-publisher
  chmod 700 mcp-publisher
)
"$tools_dir/mcp-publisher" validate server.json
if [[ ${1:-} == publish ]]; then
  "$tools_dir/mcp-publisher" login github-oidc
  "$tools_dir/mcp-publisher" publish server.json
fi
