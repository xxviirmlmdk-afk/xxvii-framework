#!/data/data/com.termux/files/usr/bin/bash

TOOLS=(
subfinder
httpx
katana
gau
waybackurls
dalfox
nuclei
ffuf
)

check_dependencies() {

missing=0

for tool in "${TOOLS[@]}"

do

if ! command -v "$tool" >/dev/null 2>&1

then

error "$tool not installed."

missing=1

else

success "$tool OK"

fi

done

if [ "$missing" -eq 1 ]

then

error "Install missing dependencies first."

exit 1

fi

}
