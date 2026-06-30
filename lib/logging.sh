#!/data/data/com.termux/files/usr/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
NC='\033[0m'

LOGFILE="logs/$(date +%F).log"

mkdir -p logs

log() {
    echo "[$(date '+%F %T')] $1" >> "$LOGFILE"
}

info() {
    echo -e "${BLUE}[*]${NC} $1"
    log "[INFO] $1"
}

success() {
    echo -e "${GREEN}[+]${NC} $1"
    log "[SUCCESS] $1"
}

warning() {
    echo -e "${YELLOW}[!]${NC} $1"
    log "[WARNING] $1"
}

error() {
    echo -e "${RED}[-]${NC} $1"
    log "[ERROR] $1"
}
