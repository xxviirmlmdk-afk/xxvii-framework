#!/data/data/com.termux/files/usr/bin/bash

banner(){

clear

cat << "EOF"

██████╗ ███████╗ ██████╗ ██████╗ ███╗   ██╗
██╔══██╗██╔════╝██╔════╝██╔═══██╗████╗  ██║
██████╔╝█████╗  ██║     ██║   ██║██╔██╗ ██║
██╔══██╗██╔══╝  ██║     ██║   ██║██║╚██╗██║
██║  ██║███████╗╚██████╗╚██████╔╝██║ ╚████║
╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝

EOF

}

timestamp(){

date +"%Y-%m-%d_%H-%M-%S"

}

create_workspace(){

RUN_DIR="output/$DOMAIN/$(timestamp)"

mkdir -p "$RUN_DIR"

mkdir -p "$RUN_DIR/subs"

mkdir -p "$RUN_DIR/live"

mkdir -p "$RUN_DIR/urls"

mkdir -p "$RUN_DIR/crawl"

mkdir -p "$RUN_DIR/params"

mkdir -p "$RUN_DIR/scans"

mkdir -p "$RUN_DIR/reports"

export RUN_DIR

}

save_stat(){

echo "$1=$2" >> "$RUN_DIR/reports/stats.txt"

}
