#!/usr/bin/env bash
set -euo pipefail

# Base directory for the project.
# Defaults to the directory where this script lives, but you can override
# by passing a path as the first argument: ./build_report.sh /path/to/project
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASE_DIR="${1:-$SCRIPT_DIR}"

SECTIONS_DIR="$BASE_DIR/sections"
OUT_FILE="$BASE_DIR/full_report.html"

# Helper to append a section if the file exists
append_section () {
  local id="$1"
  local file="$2"

  local path="$SECTIONS_DIR/$file"

  if [[ -f "$path" ]]; then
    echo "  <div id=\"$id\">" >> "$OUT_FILE"
    # indent the fragment a bit for readability
    sed 's/^/    /' "$path" >> "$OUT_FILE"
    echo "  </div>" >> "$OUT_FILE"
    echo "" >> "$OUT_FILE"
  else
    echo "WARNING: section file '$path' not found, skipping '$id'." >&2
  fi
}

# Start fresh
cat > "$OUT_FILE" <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Building Code Analysis Report</title>
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
    <nav id="report_index" class="report-index">
      <h1>Building Code Analysis Report</h1>
      <h2>Index</h2>
      <ul>
        <li><a href="#general_code_information">General Code Information</a></li>
        <li><a href="#special_requirements">Special Requirements</a></li>
        <li><a href="#height_and_area">Height and Area</a></li>
        <li><a href="#fire_resistance">Fire Resistance</a></li>
        <li><a href="#means_of_egress">Means of Egress</a></li>
        <li><a href="#plumbing_fixtures">Plumbing Fixtures</a></li>
        <li><a href="#fire_protection_systems">Fire Protection Systems</a></li>
        <li><a href="#accessibility">Accessibility</a></li>
      </ul>
    </nav>
EOF

# Insert each section in order
append_section "general_code_information" "general_code_information.html"
append_section "special_requirements"      "special_requirements.html"
append_section "height_and_area"           "height_and_area.html"
append_section "fire_resistance"           "fire_resistance.html"
append_section "means_of_egress"           "means_of_egress.html"
append_section "plumbing_fixtures"         "plumbing_fixtures.html"
append_section "fire_protection_systems"   "fire_protection_systems.html"
append_section "accessibility"             "accessibility.html"

# Close out the document
cat >> "$OUT_FILE" <<'EOF'
</body>
</html>
EOF

echo "Wrote $OUT_FILE using sections from $SECTIONS_DIR"