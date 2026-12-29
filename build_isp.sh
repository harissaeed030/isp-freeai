#!/bin/bash
# ISP Software Build Script with Advanced Features
# This script orchestrates a complete build of the ISP (Image Signal Processing) software,
# enabling advanced features such as HDR, Noise Reduction, AI-based enhancement,
# Lens Correction, White Balance, and Auto Exposure.

set -e

# Configuration
PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"
BUILD_DIR="${PROJECT_ROOT}/build"
SOURCE_DIR="${PROJECT_ROOT}/src"

# Advanced feature flags
ENABLE_HDR=1
ENABLE_NOISE_REDUCTION=1
ENABLE_AI_ENHANCEMENT=1
ENABLE_LENS_CORRECTION=1
ENABLE_WHITE_BALANCE=1
ENABLE_AUTO_EXPOSURE=1

# Create build directory
mkdir -p "${BUILD_DIR}"

# Step 1: Compile source files
echo "Compiling ISP source code..."
gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/isp_core.c" -o "${BUILD_DIR}/isp_core"

# Step 2: Build advanced modules
if [ "${ENABLE_HDR}" -eq 1 ]; then
    echo "Building HDR module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/hdr_module.c" -o "${BUILD_DIR}/hdr_module"
fi

if [ "${ENABLE_NOISE_REDUCTION}" -eq 1 ]; then
    echo "Building Noise Reduction module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/nr_module.c" -o "${BUILD_DIR}/nr_module"
fi

if [ "${ENABLE_AI_ENHANCEMENT}" -eq 1 ]; then
    echo "Building AI Enhancement module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/ai_module.c" -o "${BUILD_DIR}/ai_module"
fi

if [ "${ENABLE_LENS_CORRECTION}" -eq 1 ]; then
    echo "Building Lens Correction module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/lens_module.c" -o "${BUILD_DIR}/lens_module"
fi

if [ "${ENABLE_WHITE_BALANCE}" -eq 1 ]; then
    echo "Building White Balance module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/wb_module.c" -o "${BUILD_DIR}/wb_module"
fi

if [ "${ENABLE_AUTO_EXPOSURE}" -eq 1 ]; then
    echo "Building Auto Exposure module..."
    gcc -O2 -Wall -march=native -I"${SOURCE_DIR}" "${SOURCE_DIR}/ae_module.c" -o "${BUILD_DIR}/ae_module"
fi

# Step 3: Link all modules into final ISP binary
echo "Linking final ISP binary..."
ld -o "${BUILD_DIR}/isp_software" \
    "${BUILD_DIR}/isp_core" \
    "${BUILD_DIR}/hdr_module" \
    "${BUILD_DIR}/nr_module" \
    "${BUILD_DIR}/ai_module" \
    "${BUILD_DIR}/lens_module" \
    "${BUILD_DIR}/wb_module" \
    "${BUILD_DIR}/ae_module"

# Step 4: Post-build actions
echo "Running basic sanity check..."
"${BUILD_DIR}/isp_software" --check

echo "ISP software build complete with advanced features!"