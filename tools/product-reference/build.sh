#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SOURCE_DIR="$PROJECT_DIR/tools/product-reference"
BOOK_FILE="$SOURCE_DIR/book.yml"
REFERENCE_DOC="$SOURCE_DIR/reference-a4.docx"
HTML_TEMPLATE="$SOURCE_DIR/templates/product-reference.html"
HTML_STYLESHEET="$SOURCE_DIR/styles/product-reference.css"
OUTPUT_DIR="${1:-$PROJECT_DIR/build/product-reference}"
OUTPUT_BASENAME="unit_product_reference_v_1_1_0_kubi"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Error: required command not found: pandoc" >&2
  exit 1
fi

PDF_RENDERER=""
PDF_RENDERER_COMMAND=()
IMAGE_PYTHON_COMMAND=(python3)

if command -v weasyprint >/dev/null 2>&1; then
  PDF_RENDERER="weasyprint"
  PDF_RENDERER_COMMAND=(weasyprint)
else
  BUNDLED_SITE_PACKAGES="$PROJECT_DIR/tools/product-reference/venv/lib/python3.12/site-packages"
  if [[ -d "$BUNDLED_SITE_PACKAGES" ]] && \
    PYTHONPATH="$BUNDLED_SITE_PACKAGES" python3 -c 'import weasyprint' 2>/dev/null; then
    PDF_RENDERER="weasyprint"
    PDF_RENDERER_COMMAND=(env "PYTHONPATH=$BUNDLED_SITE_PACKAGES" python3 -m weasyprint)
    IMAGE_PYTHON_COMMAND=(env "PYTHONPATH=$BUNDLED_SITE_PACKAGES" python3)
  elif command -v google-chrome >/dev/null 2>&1; then
    PDF_RENDERER="chrome"
    PDF_RENDERER_COMMAND=(google-chrome)
  elif command -v chromium >/dev/null 2>&1; then
    PDF_RENDERER="chrome"
    PDF_RENDERER_COMMAND=(chromium)
  elif command -v chromium-browser >/dev/null 2>&1; then
    PDF_RENDERER="chrome"
    PDF_RENDERER_COMMAND=(chromium-browser)
  else
    echo "Error: a PDF renderer is required: weasyprint, Google Chrome, or Chromium" >&2
    exit 1
  fi
fi

if ! "${IMAGE_PYTHON_COMMAND[@]}" -c 'from PIL import Image' 2>/dev/null; then
  echo "Error: Python 3 and Pillow are required to prepare document images." >&2
  exit 1
fi

for required_file in \
  "$BOOK_FILE" \
  "$REFERENCE_DOC" \
  "$HTML_TEMPLATE" \
  "$HTML_STYLESHEET"; do
  if [[ ! -f "$required_file" ]]; then
    echo "Error: required file not found: $required_file" >&2
    exit 1
  fi
done

mapfile -t CHAPTERS < <(
  awk '
    /^chapters:/ { in_chapters=1; next }
    in_chapters && /^  - / { sub(/^  - /, ""); print; next }
    in_chapters && !/^  - / { exit }
  ' "$BOOK_FILE"
)

if [[ "${#CHAPTERS[@]}" -eq 0 ]]; then
  echo "Error: book.yml does not contain any chapters." >&2
  exit 1
fi

CHAPTER_PATHS=()
for chapter in "${CHAPTERS[@]}"; do
  if [[ ! -f "$PROJECT_DIR/$chapter" ]]; then
    echo "Error: chapter not found: $chapter" >&2
    exit 1
  fi
  CHAPTER_PATHS+=("$PROJECT_DIR/$chapter")
done

mapfile -t ASSETS < <(
  grep -hEo '!\[[^]]*\]\([^)]*\)' "${CHAPTER_PATHS[@]}" |
    sed 's/^.*](//;s/)$//' |
    sort -u
)

for asset in "${ASSETS[@]}"; do
  if [[ ! -f "$SOURCE_DIR/$asset" ]]; then
    echo "Error: a chapter references a missing asset: $asset" >&2
    exit 1
  fi
done

mkdir -p "$OUTPUT_DIR"

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

# Pandoc looks here first for reduced copies; the source artwork stays intact.
"${IMAGE_PYTHON_COMMAND[@]}" "$SOURCE_DIR/prepare-images.py" \
  "$SOURCE_DIR" "$TEMP_DIR" "${ASSETS[@]}"
RESOURCE_PATH="$TEMP_DIR:$SOURCE_DIR"

CONTENTS_FILE="$TEMP_DIR/contents.md"
{
  printf '%s\n' \
    '```{=openxml}' \
    '<w:p><w:r><w:br w:type="page"/></w:r></w:p>' \
    '```' \
    '' \
    '## Contenido' \
    ''

  awk '
    /^## / {
      text=$0
      sub(/^## /, "", text)
      gsub(/\*\*/, "", text)
      sub(/[[:space:]]+$/, "", text)
      print "- [" text "]{.toc-entry}"
    }
    /^### / {
      text=$0
      sub(/^### /, "", text)
      gsub(/\*\*/, "", text)
      sub(/[[:space:]]+$/, "", text)
      print "  - [" text "]{.toc-entry}"
    }
  ' "${CHAPTER_PATHS[@]}"

  printf '%s\n' \
    '' \
    '```{=openxml}' \
    '<w:p><w:r><w:br w:type="page"/></w:r></w:p>' \
    '```'
} >"$CONTENTS_FILE"

# The RP2350A-style HTML template provides its own cover and document map.
# Keep the Markdown cover for the editable Markdown and DOCX outputs only.
DOCUMENT_INPUTS=("$CONTENTS_FILE" "${CHAPTER_PATHS[@]}")
HTML_INPUTS=("${CHAPTER_PATHS[@]:1}")

MARKDOWN_FILE="$OUTPUT_DIR/$OUTPUT_BASENAME.md"
DOCX_FILE="$OUTPUT_DIR/$OUTPUT_BASENAME.docx"
HTML_FILE="$OUTPUT_DIR/$OUTPUT_BASENAME.html"
PDF_FILE="$OUTPUT_DIR/$OUTPUT_BASENAME.pdf"

pandoc \
  --from=markdown \
  --to=gfm \
  --metadata-file="$BOOK_FILE" \
  "${DOCUMENT_INPUTS[@]}" \
  --output="$MARKDOWN_FILE"

pandoc \
  --from=markdown \
  --to=docx \
  --standalone \
  --metadata-file="$BOOK_FILE" \
  --reference-doc="$REFERENCE_DOC" \
  --resource-path="$RESOURCE_PATH" \
  "${DOCUMENT_INPUTS[@]}" \
  --output="$DOCX_FILE"

pandoc \
  --from=markdown \
  --to=html5 \
  --standalone \
  --toc \
  --toc-depth=3 \
  --embed-resources \
  --metadata-file="$BOOK_FILE" \
  --template="$HTML_TEMPLATE" \
  --css="$HTML_STYLESHEET" \
  --resource-path="$RESOURCE_PATH" \
  "${HTML_INPUTS[@]}" \
  --output="$HTML_FILE"

if [[ "$PDF_RENDERER" == "weasyprint" ]]; then
  RENDER_LOG="$TEMP_DIR/pdf-render.log"
  if ! "${PDF_RENDERER_COMMAND[@]}" "$HTML_FILE" "$PDF_FILE" 2>"$RENDER_LOG"; then
    cat "$RENDER_LOG" >&2
    exit 1
  fi
  cat "$RENDER_LOG" >&2
  # WeasyPrint can return success after omitting images that failed to load.
  if grep -q '^ERROR:' "$RENDER_LOG"; then
    echo "Error: WeasyPrint reported rendering errors; document build failed." >&2
    exit 1
  fi
else
  "${PDF_RENDERER_COMMAND[@]}" \
    --headless \
    --no-sandbox \
    --disable-gpu \
    --no-pdf-header-footer \
    --print-to-pdf="$PDF_FILE" \
    "file://$HTML_FILE"
fi

if [[ ! -s "$PDF_FILE" ]]; then
  echo "Error: WeasyPrint did not generate the PDF." >&2
  exit 1
fi

echo "Product reference built successfully:"
echo "  Markdown: $MARKDOWN_FILE"
echo "  DOCX:     $DOCX_FILE"
echo "  HTML:     $HTML_FILE"
echo "  PDF:      $PDF_FILE"
