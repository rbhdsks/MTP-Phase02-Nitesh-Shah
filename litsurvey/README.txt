papers_for_lit_survey — Nepali LLM Preference Arena thesis

Contents
--------
Literature_Survey_Summaries.md    - 11 papers, grouped by theme,
                                    one-paragraph summary each,
                                    tied to the thesis argument
papers/download_pdfs.sh           - one-command download of all 11 PDFs
                                    (arxiv was blocked in the Claude
                                    session where this zip was built,
                                    so PDFs are not included)

How to get the PDFs
-------------------
cd papers
bash download_pdfs.sh

Or click each arxiv link in Literature_Survey_Summaries.md and hit
"Download PDF" manually.

Papers (short list)
-------------------
A. Context Effects & Choice Models
   01 Seshadri et al. (ICML 2019) - CDM; primary paper
   02 Rosenfeld et al. (ICML 2020) - set-dependent neural choice
   03 Tomlinson & Benson (KDD 2021) - interpretable feature context

B. LLM Arena & Evaluation
   04 Chiang et al. (ICML 2024) - Chatbot Arena
   05 Zheng et al. (NeurIPS 2023) - LLM-as-a-Judge, MT-Bench
   06 Dubois et al. (2024) - Length-controlled AlpacaEval

C. Bias in Preference Judgments
   07 Wang et al. (2023) - LLMs are not fair evaluators

D. Preference Learning / RLHF
   08 Rafailov et al. (NeurIPS 2023) - DPO
   09 Munos et al. (ICML 2024) - Nash Learning from HF

E. Bradley-Terry & Ranking Theory
   10 Shah et al. (2016) - Stochastically transitive models

F. Indic / Nepali TTS
   11 Anand et al. (2026) - Preferences of a Voice-First Nation
