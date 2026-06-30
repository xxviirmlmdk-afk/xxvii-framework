bootstrap() {

    initialize_framework

    if [ ! -d "$HOME/recon-framework/wordlists/SecLists" ]; then
        echo "[*] Installing SecLists..."
        git clone https://github.com/danielmiessler/SecLists \
            wordlists/SecLists
    fi

    if [ ! -d "$HOME/.local/nuclei-templates" ]; then
        echo "[*] Downloading Nuclei templates..."
        nuclei -update-templates
    fi

}
