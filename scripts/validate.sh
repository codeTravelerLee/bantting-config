#!/usr/bin/env bash
set -euo pipefail

# 모든 Kustomize 오버레이 빌드 및 스키마 검증 스크립트임
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if command -v kustomize >/dev/null 2>&1; then
  KUSTOMIZE_CMD=(kustomize build)
elif command -v kubectl >/dev/null 2>&1; then
  KUSTOMIZE_CMD=(kubectl kustomize)
else
  echo "kustomize 또는 kubectl 이 필요함" >&2
  exit 1
fi

OVERLAYS=(
  "apps/platform/overlays/qa"
  "apps/platform/overlays/prod"
  "apps/backend/overlays/qa"
  "apps/backend/overlays/prod"
  "apps/frontend/overlays/qa"
  "apps/frontend/overlays/prod"
)

for overlay in "${OVERLAYS[@]}"; do
  echo "==> Building ${overlay}"
  rendered="$("${KUSTOMIZE_CMD[@]}" "${ROOT_DIR}/${overlay}")"
  if command -v kubeconform >/dev/null 2>&1; then
    printf '%s\n' "${rendered}" | kubeconform -strict -ignore-missing-schemas -summary
  fi
done

echo "모든 오버레이 검증 통과함"
