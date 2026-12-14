#!/usr/bin/env bash
# Regenerates static index.html from resume.md and syncs the latest public CV PDF.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PUBLIC_PDF_SRC="/mnt/c/Maha/dev/InterviewPrep/2026-12-Post-Cerebras/102_resume_updates/cv_public/Mahanth_Yalla_MLE_MTechAI_IISc_CV_Public.pdf"
PUBLIC_PDF_NAME="Mahanth_Yalla_MLE_MTechAI_IISc_CV_Public.pdf"

if [[ -f "$PUBLIC_PDF_SRC" ]]; then
  cp "$PUBLIC_PDF_SRC" "$SCRIPT_DIR/$PUBLIC_PDF_NAME"
  echo "[ok] Copied public CV PDF ($PUBLIC_PDF_NAME)"
else
  echo "[warn] Public CV PDF not found at $PUBLIC_PDF_SRC; keeping existing copy."
fi

python3 - "$SCRIPT_DIR/resume.md" "$SCRIPT_DIR/index.html" "$PUBLIC_PDF_NAME" <<'PY'
import html, re, sys
from pathlib import Path

md_text = Path(sys.argv[1]).read_text(encoding="utf-8")
pdf_name = sys.argv[3]

def render_inline(text: str) -> str:
    text = html.escape(text, quote=False)
    text = re.sub(r'\[([^\]]+)\]\((https?://[^)]+)\)', r'<a href="\2" target="_blank" rel="noreferrer">\1</a>', text)
    text = re.sub(r'\*\*([^*]+)\*\*', r'<strong>\1</strong>', text)
    text = re.sub(r'(?<!\w)_([^_]+)_(?!\w)', r'<em>\1</em>', text)
    text = re.sub(r'\*([^*]+)\*', r'<em>\1</em>', text)
    return text

lines = md_text.splitlines()
out = []
in_ul = False
for raw in lines:
    line = raw.strip()
    if not line:
        if in_ul:
            out.append("</ul>")
            in_ul = False
        continue
    if line.startswith("# "):
        if in_ul:
            out.append("</ul>"); in_ul = False
        out.append(f"<h1>{render_inline(line[2:])}</h1>")
    elif line.startswith("### "):
        if in_ul:
            out.append("</ul>"); in_ul = False
        out.append(f"<h3>{render_inline(line[4:])}</h3>")
    elif line.startswith("## "):
        if in_ul:
            out.append("</ul>"); in_ul = False
        out.append(f"<h2>{render_inline(line[3:])}</h2>")
    elif line.startswith("- "):
        if not in_ul:
            out.append("<ul>")
            in_ul = True
        out.append(f"  <li>{render_inline(line[2:])}</li>")
    else:
        if in_ul:
            out.append("</ul>"); in_ul = False
        out.append(f"<p>{render_inline(line)}</p>")

if in_ul:
    out.append("</ul>")

body_html = "\n        ".join(out)

page = f"""<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mahanth Yalla | CV &amp; Resume (Machine Learning Engineer)</title>
    <meta name="description" content="CV of Mahanth Yalla: Machine Learning Engineer at Cerebras Systems (LLM evaluation and inference), M.Tech AI from IISc Bengaluru, pre-trained LLMs up to 1B parameters.">
    <meta name="author" content="Mahanth Yalla">
    <link rel="canonical" href="https://mahanthyalla.in/resume/">
    <meta property="og:title" content="Mahanth Yalla | CV &amp; Resume (Machine Learning Engineer)">
    <meta property="og:description" content="CV of Mahanth Yalla: Machine Learning Engineer at Cerebras Systems, M.Tech (AI) IISc Bengaluru.">
    <meta property="og:url" content="https://mahanthyalla.in/resume/">
    <meta property="og:type" content="profile">
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="actions">
        <a class="action-btn" href="https://mahanthyalla.in/" title="Back to Home">← Home</a>
        <button id="theme-toggle" title="Toggle Dark/Light Mode">🌙</button>
        <a id="print-btn" class="action-btn" href="{pdf_name}" download="Mahanth_Yalla_MLE_CV.pdf" title="Download Synced PDF CV">🖨️ PDF</a>
    </div>

    <main id="resume-content" class="container">
        {body_html}
    </main>

    <script src="script.js"></script>
</body>
</html>
"""

Path(sys.argv[2]).write_text(page, encoding="utf-8")
print(f"[ok] Generated {sys.argv[2]}")
PY
