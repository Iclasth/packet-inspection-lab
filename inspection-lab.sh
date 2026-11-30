#!/bin/sh

# Diretorio de saida para relatorios locais
REPORT_DIR="reports"
mkdir -p "$REPORT_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUT_FILE="$REPORT_DIR/inspection-lab-${TIMESTAMP}.txt"

# Cabecalho inicial do relatorio (sobrescreve se o arquivo ja existir)
{
  echo "=========================================="
  echo "RELATORIO DE INSPECAO DE TRAFEGO (SOMENTE LEITURA)"
  echo "Data/Hora: $(date)"
  echo "Host: $(hostname)"
  echo "=========================================="
  echo ""
} > "$OUT_FILE"

# Funcao auxiliar para registrar cada comando e sua saida
run_section() {
  TITLE="$1"
  CMD="$2"

  {
    echo "--- $TITLE ($CMD) ---"
    sh -c "$CMD" 2>&1
    echo ""
  } >> "$OUT_FILE"
}

run_section "Investiga servidores DNS" "dig +short google.com"
run_section "Diagnostico de Conectividade" "ping -c 4 google.com"
run_section "Traçador de Rotas" "traceroute google.com"
run_section "Captura e Analise de Trafego" "tcpdump -i any"
run_section "Configura o Firewall Descomplicado" "ufw status verbose"
echo "Relatorio salvo em: $OUT_FILE"