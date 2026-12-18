# Literature Survey — Nepali LLM Preference Arena & Context Effects

**For:** M.Tech Phase II thesis — "Computational Investigation of Context Effects in Choice Data" (Nepali LLM preference arena)
**Prepared:** Dec 2026
**Framing:** Context effects potentially break the IIA assumption underlying arena-style LLM evaluation and RLHF preference learning. These 11 papers form the foundation for that thesis argument.

---

## A. Context Effects & Choice Models (theoretical foundation)

### 1. Discovering Context Effects from Raw Choice Data
**Authors:** Arjun Seshadri, Alexander Peysakhovich, Johan Ugander
**Venue:** ICML 2019 · arXiv:1902.03266
**Link:** https://arxiv.org/abs/1902.03266

This is the primary paper for the thesis. Standard preference learning assumes choices come from a stable underlying utility, but experimental economics shows that the composition of the choice set itself can shift decisions — violating IIA. The authors introduce the Context-Dependent Random utility Model (CDM), an extension of the Multinomial Logit that captures a specific class of choice-set effects as a second-order approximation to any general choice system. The model is identifiable, fit by maximum likelihood, and interpretable. Directly motivates the Nepali arena study: if CDM fits pairwise + 3-way LLM votes significantly better than MNL, that is quantitative evidence that LLM arena rankings are menu-dependent.

### 2. Predicting Choice with Set-Dependent Aggregation
**Authors:** Nir Rosenfeld, Kojin Oshiba, Yaron Singer
**Venue:** ICML 2020 · arXiv:1906.06365
**Link:** https://arxiv.org/abs/1906.06365

Proposes a neural choice framework that respects set-based invariances known from behavioral economics (e.g., regularity, symmetry). The authors derive a general model class that can express arbitrary set-dependent choice patterns while retaining favorable sample complexity and end-to-end trainability. Useful as a stronger baseline than CDM — the Nepali thesis can compare low-rank CDM (interpretable) against a neural set-aggregator (flexible) on the same votes, trading interpretability for fit quality.

### 3. Learning Interpretable Feature Context Effects in Discrete Choice
**Authors:** Kiran Tomlinson, Austin R. Benson
**Venue:** KDD 2021 · arXiv:2009.03417
**Link:** https://arxiv.org/abs/2009.03417

Most context-effect detection methods require specifying beforehand which effect to look for (compromise, attraction, similarity). The authors propose a method that automatically discovers a broad family of feature-level context effects from raw choice data, with interpretable statistical tests. They uncover new context effects in standard benchmark datasets. For the Nepali arena, this provides the statistical machinery to claim "context effect X is significant" with p-values, which is what reviewers will ask for.

---

## B. LLM Arena & Current Evaluation Practice

### 4. Chatbot Arena: An Open Platform for Evaluating LLMs by Human Preference
**Authors:** Wei-Lin Chiang, Lianmin Zheng, Ying Sheng, Anastasios Angelopoulos, et al. (LMSYS)
**Venue:** ICML 2024 · arXiv:2403.04132
**Link:** https://arxiv.org/abs/2403.04132

The reference paper for the LLM arena paradigm the thesis is critiquing. Describes the Chatbot Arena platform — crowdsourced pairwise comparisons over 240K+ votes, Bradley-Terry ranking on the back end, broad model coverage. The methodology section is the target: the entire ranking pipeline assumes IIA holds across the model set shown to each voter. The Nepali thesis directly asks "what if it doesn't?" and provides a controlled empirical test.

### 5. Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena
**Authors:** Lianmin Zheng, Wei-Lin Chiang, Ying Sheng, et al.
**Venue:** NeurIPS 2023 Datasets & Benchmarks · arXiv:2306.05685
**Link:** https://arxiv.org/abs/2306.05685

Introduces MT-Bench and formalizes the "LLM-as-a-judge" paradigm, then documents its biases — position bias, verbosity bias, self-enhancement bias — and mitigation strategies. Reports GPT-4 agrees with humans at ~80%. For the Nepali thesis this matters two ways: (a) it names specific biases the thesis must separate from genuine context effects, and (b) it opens the door to running the arena with an LLM-judge arm as a cheap comparison to the human data.

### 6. Length-Controlled AlpacaEval: A Simple Way to Debias Automatic Evaluators
**Authors:** Yann Dubois, Balázs Galambosi, Percy Liang, Tatsunori Hashimoto
**Venue:** arXiv:2404.04475 (2024)
**Link:** https://arxiv.org/abs/2404.04475

Shows that LLM judges systematically prefer longer responses, and corrects for it with a regression-based counterfactual (predict preferences with length-difference set to zero). Spearman correlation with Chatbot Arena rises from 0.94 to 0.98 after the fix. For the Nepali arena, response length is a known confound in Devanagari vs Romanized output, and this paper's method is a clean baseline for isolating genuine preference from length artifacts in human votes.

---

## C. Bias in Preference Judgments

### 7. Large Language Models are not Fair Evaluators
**Authors:** Peiyi Wang, Lei Li, Liang Chen, et al.
**Venue:** arXiv:2305.17926 (ACL community reference)
**Link:** https://arxiv.org/abs/2305.17926

Demonstrates a severe position bias in LLM judges — swapping the order of two candidate responses can flip the verdict in a large fraction of cases (in one setup, Vicuna-13B beats ChatGPT on 66/80 queries only because ChatGPT was the judge). Proposes a three-part calibration (multiple-evidence, balanced-position, human-in-the-loop). This is critical for the Nepali arena's experimental design: position bias must be controlled (randomized display order, within-subject counterbalancing) *before* any context-effect claim can be made, otherwise the effect you measure is confounded with order.

---

## D. Preference Learning & RLHF

### 8. Direct Preference Optimization: Your Language Model is Secretly a Reward Model
**Authors:** Rafael Rafailov, Archit Sharma, Eric Mitchell, Stefano Ermon, Christopher Manning, Chelsea Finn
**Venue:** NeurIPS 2023 · arXiv:2305.18290
**Link:** https://arxiv.org/abs/2305.18290

DPO reformulates RLHF as a closed-form classification problem over pairwise preferences, bypassing explicit reward modeling. It has become the dominant alignment method post-2024. For the thesis this matters because DPO's loss *implicitly assumes a Bradley-Terry preference model* — if real human preferences exhibit CDM-style context effects, then DPO fits a misspecified reward and its downstream models inherit those biases. This is the "so what does this mean for the field" bridge in the paper.

### 9. Nash Learning from Human Feedback
**Authors:** Rémi Munos, Michal Valko, Daniele Calandriello, et al. (Google DeepMind)
**Venue:** ICML 2024 · arXiv:2312.00886
**Link:** https://arxiv.org/abs/2312.00886

Proposes NLHF — instead of fitting a scalar reward model, learn a pairwise preference model and find the Nash equilibrium policy. Argues scalar reward models cannot capture the full range of human preferences and are sampling-distribution dependent. Theoretically, NLHF is *the* alignment method that would handle context-effect-laden preferences correctly, because it never assumes utilities are context-free. The Nepali thesis's empirical evidence for context effects is exactly the motivation NLHF's theoretical argument currently lacks.

---

## E. Bradley-Terry & Ranking Theory

### 10. Stochastically Transitive Models for Pairwise Comparisons: Statistical and Computational Issues
**Authors:** Nihar B. Shah, Sivaraman Balakrishnan, Adityanand Guntuboyina, Martin J. Wainwright
**Venue:** JMLR / NeurIPS circle · arXiv:1510.05610
**Link:** https://arxiv.org/abs/1510.05610

Studies a general flexible pairwise-comparison model class (Strong Stochastic Transitivity, SST) that strictly contains Bradley-Terry and Thurstone, and gives explicit examples where BT/Thurstone fit poorly even though the preference data satisfies transitivity. Shows minimax-optimal estimation rates and proposes consistent algorithms. For the Nepali thesis this provides the theoretical ceiling: how much better can a model do than BT if transitivity holds? It also supplies the statistical language ("BT is misspecified when …") the thesis needs.

---

## F. Indic / Nepali LLM Evaluation (Srija Anand paper)

### 11. Preferences of a Voice-First Nation: Large-Scale Pairwise Evaluation and Preference Analysis for TTS in Indian Languages
**Authors:** Srija Anand, Ashwin Sankar, Ishvinder Sethi, Aaditya Pareek, Kartik Rajput, Gaurav Yadav, Nikhil Narasimhan, Adish Pandya, Deepon Halder, Mohammed Safi Ur Rahman Khan, Praveen S, Shobhit Banga, Mitesh M Khapra (IIT Madras, AI4Bharat, Josh Talks)
**Venue:** arXiv:2604.21481 (2026)
**Link:** https://arxiv.org/abs/2604.21481

The closest methodological sibling to the Nepali thesis arena. Collects 120,000+ pairwise comparisons from 1,900+ native raters across 7 TTS systems and 10 Indic languages, over 5,000 native and code-mixed sentences. Evaluates six perceptual axes beyond overall preference (intelligibility, expressiveness, voice quality, liveliness, noise, hallucinations), fits Bradley-Terry leaderboards, and uses SHAP to explain what drives human choice. The thesis differs in two important ways: (a) it targets LLM text, not TTS; and (b) it explicitly collects 3-way choices to test IIA, where this paper stays within pure pairwise BT. The paper's scale and infrastructure give a concrete benchmark to cite for recruitment targets, quality control, and axis design.

---

## Suggested citation order for the thesis

- **Chapter 1 (motivation):** 4, 5 → set up arena paradigm; 1 → the problem
- **Chapter 2 (theory):** 1, 2, 3, 10 → choice models and ranking
- **Chapter 3 (related work on biases):** 6, 7 → existing bias literature
- **Chapter 4 (why this matters for alignment):** 8, 9 → RLHF/DPO/NLHF connection
- **Chapter 5 (related datasets/benchmarks):** 11 → closest methodological precedent

## PDFs

The PDFs couldn't be downloaded in this session (arxiv.org is blocked by the agent proxy). Each paper's arxiv abstract link is above — click and hit "Download PDF" to grab each. A ready-to-run shell script `download_pdfs.sh` is included in the zip for one-command download on your own machine.
