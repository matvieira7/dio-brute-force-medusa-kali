#!/usr/bin/env bash
# ==============================================================================
# recon_lab.sh - Reconhecimento inicial em ambiente de laboratório controlado
# Uso: ./scripts/recon_lab.sh <TARGET_IP>
# Exemplo: ./scripts/recon_lab.sh 192.168.56.101
# ==============================================================================

set -euo pipefail

if [[ $# -lt 1 ]]; then
    echo "Uso: $0 <TARGET_IP>"
    echo "Exemplo: $0 192.168.56.101"
    exit 1
fi

TARGET_IP="$1"
OUTPUT_DIR="scans"
mkdir -p "$OUTPUT_DIR"

echo "[*] Iniciando reconhecimento no alvo: $TARGET_IP"
echo "[*] Resultados serao salvos em: $OUTPUT_DIR/"

# 1. Varredura de portas e deteccao de servicos nos alvos do desafio (FTP, HTTP, SMB)
echo "[+] Executando Nmap (portas 21, 80, 139, 445)..."
nmap -sV -sC -p 21,80,139,445 "$TARGET_IP" -oN "$OUTPUT_DIR/nmap_services_${TARGET_IP}.txt"

# 2. Enumeracao de usuarios via SMB (NSE scripts)
echo "[+] Executando scripts NSE para enumeracao SMB..."
nmap --script smb-enum-users,smb-os-discovery -p 139,445 "$TARGET_IP" -oN "$OUTPUT_DIR/nmap_smb_${TARGET_IP}.txt"

# 3. Enumeracao detalhada com enum4linux (se instalado no Kali)
if command -v enum4linux >/dev/null 2>&1; then
    echo "[+] Executando enum4linux -U para listar usuarios..."
    enum4linux -U "$TARGET_IP" | tee "$OUTPUT_DIR/enum4linux_users_${TARGET_IP}.txt"
else
    echo "[!] enum4linux nao encontrado. Pulando esta etapa."
fi

echo "[*] Reconhecimento concluido."
