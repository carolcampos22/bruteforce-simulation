#!/usr/bin/env bash
#
# Enumeração de usuários via SMB (sessão nula) com enum4linux e smbclient.
# Uso: ./enum_smb_usuarios.sh <IP_ALVO>
#
# Requer: enum4linux e smbclient instalados (Kali Linux já traz por padrão).

set -euo pipefail

ALVO="${1:?Informe o IP do alvo. Uso: $0 <IP_ALVO>}"

echo "== Listando compartilhamentos SMB em $ALVO (sessão nula) =="
smbclient -L "$ALVO" -N || true

echo
echo "== Enumerando usuários via enum4linux em $ALVO =="
enum4linux -U "$ALVO"
