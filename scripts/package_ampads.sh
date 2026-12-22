#!/usr/bin/env bash
set -euo pipefail

# 非破坏性打包脚本：仅读取源 AMPADS 目录并输出 zip 到 dist/，不会修改或删除源目录。
VERSION="${1:-1.0.0}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
SOURCE_DIR="${2:-${REPO_DIR}/../poseidonForecast/PFAFoundation/Framework/AMPADS}"
DIST_DIR="${REPO_DIR}/dist"
ZIP_PATH="${DIST_DIR}/AMPADS-${VERSION}.zip"

if [[ ! -d "${SOURCE_DIR}" ]]; then
  echo "Error: 源目录不存在: ${SOURCE_DIR}" >&2
  exit 1
fi

PARENT_DIR="$(cd "$(dirname "${SOURCE_DIR}")" && pwd)"
FOLDER_NAME="$(basename "${SOURCE_DIR}")"

if [[ "${FOLDER_NAME}" != "AMPADS" ]]; then
  echo "Error: 源目录名应为 AMPADS，当前为: ${FOLDER_NAME}" >&2
  exit 1
fi

mkdir -p "${DIST_DIR}"

if [[ -e "${ZIP_PATH}" ]]; then
  echo "Error: 输出文件已存在，避免覆盖: ${ZIP_PATH}" >&2
  exit 1
fi

echo "正在打包 ${SOURCE_DIR} -> ${ZIP_PATH} ..."
(
  cd "${PARENT_DIR}"
  zip -r -y -q "${ZIP_PATH}" "${FOLDER_NAME}" -x "*.DS_Store" -x "*/.DS_Store" -x "__MACOSX/*"
)

FILE_SIZE_BYTES="$(stat -f%z "${ZIP_PATH}")"
FILE_SIZE_HUMAN="$(du -h "${ZIP_PATH}" | awk '{print $1}')"
SHA256="$(shasum -a 256 "${ZIP_PATH}" | awk '{print $1}')"

echo "打包完成:"
echo "  文件:   ${ZIP_PATH}"
echo "  大小:   ${FILE_SIZE_HUMAN} (${FILE_SIZE_BYTES} bytes)"
echo "  SHA256: ${SHA256}"

# GitHub Release 单个附件硬限制为 2 GiB
MAX_BYTES=$((2 * 1024 * 1024 * 1024))
if (( FILE_SIZE_BYTES >= MAX_BYTES )); then
  echo "Warning: 文件大小已超过 GitHub Release 2 GiB 上限！" >&2
  exit 2
fi
