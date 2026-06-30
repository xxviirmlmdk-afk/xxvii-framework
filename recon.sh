#!/data/data/com.termux/files/usr/bin/bash

# ==================================================
# Recon Automation Script
# For Authorized Security Assessments Only
# ==================================================

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 domain.com"
    exit 1
fi

DOMAIN="$1"

DATE=$(date +"%Y-%m-%d_%H-%M")
OUTPUT="recon-$DOMAIN-$DATE"

mkdir -p "$OUTPUT"/{subs,live,urls,crawl,params,scan,logs}

echo "[*] Output directory: $OUTPUT"

###############################################
# Subdomain Enumeration
###############################################

echo "[*] Running subfinder..."

subfinder -d "$DOMAIN" -silent \
| sort -u \
> "$OUTPUT/subs/subdomains.txt"

###############################################
# Live Hosts
###############################################

echo "[*] Checking live hosts..."

httpx \
-l "$OUTPUT/subs/subdomains.txt" \
-silent \
> "$OUTPUT/live/live.txt"

###############################################
# Crawling
###############################################

echo "[*] Crawling..."

katana \
-list "$OUTPUT/live/live.txt" \
-silent \
> "$OUTPUT/crawl/katana.txt"

###############################################
# Historical URLs
###############################################

echo "[*] Running gau..."

gau "$DOMAIN" \
> "$OUTPUT/urls/gau.txt"

echo "[*] Running waybackurls..."

echo "$DOMAIN" \
| waybackurls \
> "$OUTPUT/urls/wayback.txt"

###############################################
# Merge URLs
###############################################

cat \
"$OUTPUT/crawl/katana.txt" \
"$OUTPUT/urls/gau.txt" \
"$OUTPUT/urls/wayback.txt" \
| sort -u \
> "$OUTPUT/urls/all_urls.txt"

###############################################
# Parameterized URLs
###############################################

grep "=" "$OUTPUT/urls/all_urls.txt" \
| sort -u \
> "$OUTPUT/params/params.txt"

###############################################
# XSS Scan
###############################################

echo "[*] Running Dalfox..."

dalfox file \
"$OUTPUT/params/params.txt" \
--silence \
--output "$OUTPUT/scan/dalfox.txt"

###############################################
# Nuclei Scan
###############################################

echo "[*] Running nuclei..."

nuclei \
-l "$OUTPUT/live/live.txt" \
-silent \
-o "$OUTPUT/scan/nuclei.txt"

###############################################
# FFUF Example
###############################################

echo
echo "[*] To perform directory fuzzing manually:"
echo
echo "ffuf -w SecLists/Discovery/Web-Content/common.txt \\"
echo "     -u https://target/FUZZ"
echo

echo "===================================="
echo "Recon Complete"
echo "===================================="

echo "Subdomains:"
wc -l "$OUTPUT/subs/subdomains.txt"

echo "Live Hosts:"
wc -l "$OUTPUT/live/live.txt"

echo "URLs:"
wc -l "$OUTPUT/urls/all_urls.txt"

echo "Parameterized URLs:"
wc -l "$OUTPUT/params/params.txt"

echo
echo "Results saved in:"
echo "$OUTPUT"
