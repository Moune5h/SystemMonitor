
#!/usr/bin/env bash

# Stop on errors, undefined variables and failed pipelines.
set -Eeuo pipefail

# Project root directory
PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Build configuration
BUILD_DIR="${PROJECT_DIR}/build"
IMAGE_DIR="${PROJECT_DIR}/image"
BIN_DIR="${IMAGE_DIR}/bin"

# Application executable name
APP_NAME="system_monitor"

echo "=================================="
echo "     SystemMonitor Build"
echo "=================================="

# 1. Check required tools
for tool in cmake g++; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "ERROR: Required tool '$tool' not found."
        exit 1
    fi
done

# 2. Create directories
mkdir -p "$BUILD_DIR"
mkdir -p "$BIN_DIR"

echo "[INFO] Build directory: $BUILD_DIR"
echo "[INFO] Output directory: $BIN_DIR"

# 3. Configure project
echo "[INFO] Configuring project..."

cmake -S "$PROJECT_DIR" \
      -B "$BUILD_DIR" \
      -DCMAKE_BUILD_TYPE=Debug

# 4. Compile application
echo "[INFO] Compiling project..."

cmake --build "$BUILD_DIR" --parallel

# 5. Verify executable
SOURCE_EXECUTABLE="${BUILD_DIR}/${APP_NAME}"

if [[ ! -x "$SOURCE_EXECUTABLE" ]]; then
    echo "ERROR: Executable not generated."
    exit 1
fi

# 6. Copy executable into image/bin
install -m 0755 "$SOURCE_EXECUTABLE" \
    "${BIN_DIR}/${APP_NAME}"

echo "=================================="
echo "BUILD SUCCESSFUL"
echo "Executable: ${BIN_DIR}/${APP_NAME}"
echo "=================================="

