#!/usr/bin/env bash
set -e

# Create dist directory if it doesn't exist
mkdir -p dist

# Define the platforms to build for
platforms=(
    "linux-amd64"
    "linux-arm64"
    "darwin-amd64"
    "darwin-arm64"
    "windows-amd64.exe"
    "windows-arm64.exe"
)

echo "Building binaries for gh-repo-stats..."

# Copy the main script to each platform-specific binary
for platform in "${platforms[@]}"; do
    echo "Building for $platform"
    cp gh-repo-stats "dist/$platform"
    chmod +x "dist/$platform"
done

echo "Build completed. Binaries available in dist/:"
ls -la dist/
