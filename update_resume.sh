#!/usr/bin/env bash
# Syncs the latest public 2-page CV PDF from 102_resume_updates/cv_public/ into this repo.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PUBLIC_PDF_SRC="/mnt/c/Maha/dev/InterviewPrep/2026-12-Post-Cerebras/102_resume_updates/cv_public/Mahanth_Yalla_MLE_MTechAI_IISc_CV_Public.pdf"
PUBLIC_PDF_NAME="Mahanth_Yalla_MLE_MTechAI_IISc_CV_Public.pdf"

if [[ -f "$PUBLIC_PDF_SRC" ]]; then
  cp "$PUBLIC_PDF_SRC" "$SCRIPT_DIR/$PUBLIC_PDF_NAME"
  echo "[ok] Synced $PUBLIC_PDF_NAME"
else
  echo "[warn] Public CV PDF not found at $PUBLIC_PDF_SRC; keeping existing copy."
fi
