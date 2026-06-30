#!/data/data/com.termux/files/usr/bin/bash

generate_report(){

REPORT="$RUN_DIR/reports/report.md"

cat > "$REPORT" << EOF

# Recon Report

Target

$DOMAIN

Date

$(date)

---

Subdomains

$(wc -l < "$RUN_DIR/subs/subdomains.txt")

Live Hosts

$(wc -l < "$RUN_DIR/live/live.txt")

URLs

$(wc -l < "$RUN_DIR/urls/all_urls.txt")

Parameterized URLs

$(wc -l < "$RUN_DIR/params/params.txt")

EOF

if [ -f "$RUN_DIR/scans/dalfox.txt" ]

then

echo "" >> "$REPORT"

echo "## Dalfox Results" >> "$REPORT"

cat "$RUN_DIR/scans/dalfox.txt" >> "$REPORT"

fi

if [ -f "$RUN_DIR/scans/nuclei.txt" ]

then

echo "" >> "$REPORT"

echo "## Nuclei Results" >> "$REPORT"

cat "$RUN_DIR/scans/nuclei.txt" >> "$REPORT"

fi

success "Report saved to $REPORT"

}
