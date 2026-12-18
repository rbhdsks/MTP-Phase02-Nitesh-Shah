#!/usr/bin/env bash
# Downloads all 11 papers from arxiv into this folder.
# Usage: bash download_pdfs.sh
set -e
cd "$(dirname "$0")"

declare -a papers=(
  "01_Seshadri_ContextEffects_ICML2019.pdf|1902.03266"
  "02_Rosenfeld_SetDependent_ICML2020.pdf|1906.06365"
  "03_Tomlinson_InterpretableContext_KDD2021.pdf|2009.03417"
  "04_Chiang_ChatbotArena_ICML2024.pdf|2403.04132"
  "05_Zheng_LLMJudge_MTBench_NeurIPS2023.pdf|2306.05685"
  "06_Dubois_LengthControlledAlpacaEval_2024.pdf|2404.04475"
  "07_Wang_NotFairEvaluators_2023.pdf|2305.17926"
  "08_Rafailov_DPO_NeurIPS2023.pdf|2305.18290"
  "09_Munos_NashLHF_ICML2024.pdf|2312.00886"
  "10_Shah_StochasticallyTransitive_2016.pdf|1510.05610"
  "11_Anand_VoiceFirstNation_2026.pdf|2604.21481"
)

for entry in "${papers[@]}"; do
  fname="${entry%%|*}"
  arxiv_id="${entry##*|}"
  if [ -f "$fname" ]; then
    echo "SKIP  $fname (already exists)"
    continue
  fi
  echo "GET   $fname  <- arxiv:$arxiv_id"
  curl -sSL -o "$fname" "https://arxiv.org/pdf/$arxiv_id"
done

echo
echo "Done. $(ls -1 *.pdf 2>/dev/null | wc -l) PDFs in $(pwd)"
