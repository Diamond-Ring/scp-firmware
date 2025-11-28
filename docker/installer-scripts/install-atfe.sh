#
# Arm SCP/MCP Software
# Copyright (c) 2025, Arm Limited and Contributors. All rights reserved.
#
# SPDX-License-Identifier: BSD-3-Clause
#

set -e

tool_dir=$1
version=$2
architecture=$(uname -m)
platform="Linux"

version_major="${version%%.*}"

# Download URLs
echo "Install ATfe: $version (major: $version_major) to dir: $tool_dir"

atfe_download_url="https://github.com/arm/arm-toolchain/releases/download"
atfe_url="${atfe_download_url}/release-${version}-ATfE/ATfE-${version}-${platform}-${architecture}.tar.xz"
atfe_newlib_url="${atfe_download_url}/release-${version}-ATfE/ATfE-newlib-nano-overlay-${version}.tar.xz"

# Create toolchain directory
mkdir -p ${tool_dir}

# Create temporary files for ATfE and newlib overlay files to download
atfe_tmpfile=$(mktemp)
atfe_newlib_tmpfile=$(mktemp)

# Delete temporary files on script exit
trap 'rm -f "$atfe_tmpfile" "$atfe_newlib_tmpfile"' EXIT

# Download ATfE and newlib overlay from Artifactory
wget -O "$atfe_tmpfile" "$atfe_url"
wget -O "$atfe_newlib_tmpfile" "$atfe_newlib_url"

# Extract ATfE to tool directory removing container directory
tar -xf "$atfe_tmpfile" --strip-components=1 -C "$tool_dir"

# Extract ATfE overlay to tool directory
tar -xf "$atfe_newlib_tmpfile" -C "$tool_dir"
