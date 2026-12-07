# Open Reproduction Archive: Generative AI Performance Gains, Retention Ratios, Cognitive Delegation, and Reporting Standards

This repository contains all standardized English datasets, human inter-rater reliability summaries, extended metascientific audit datasets, statistical outputs, publication figures, protocols, and reproduction scripts accompanying the manuscript *"Only one-third of generative AI performance gains survive removal as independent learning."*

## Repository Structure

- `data/`
  - `dataset_s1_fulltext_252_assessment.csv`: Full-text eligibility and status assessment across all 252 unique studies.
  - `dataset_s2_primary_101_characteristics.csv`: Characteristics of the 101 primary English direct-use experiments (20,977 learners; 65 RCTs, 33 quasi-experiments, 3 crossover trials).
  - `dataset_s3a_multiarm_10_head_to_head.csv`: 10 within-study head-to-head multi-arm withdrawal trials (20 effects; 7 RCTs, 3 quasi-experiments).
  - `dataset_s3b_dual_phase_2x2_7.csv`: 7 dual-phase multi-arm trials (21 effects) tracking assisted practice and unassisted removal.
  - `dataset_s4_human_interrater_reliability_63.csv`: Stratified 25% (n = 63/252) independent blind double-coding reliability metrics by educational technology specialists (C1–C5 kappa = 0.900; test-time AI status kappa = 0.780; continuous Hedges' g ICC(A,1) = 0.999).
  - `dataset_s5_conclusion_measurement_mismatch_100.csv`: Human-verified conclusion-measurement mismatch audit across 100 T0/T4 studies.
  - `dataset_s6_five_item_reporting_audit_195.csv`: Human-verified five-item assessment-reporting completeness audit across 195 direct-use studies (5/195 = 2.6% complete all five).
  - `dataset_s7_delegation_gradient_231.csv`: Human-verified four-level cognitive delegation gradient (L0 static material to L3 unrestricted generation) and guardrail/control specification ratings.
  - `dataset_s8_model_generations_252.csv`: Human-verified LLM model mentions and generation tiers across all 252 full texts (82/252 = 32.5% omit specific version).
  - `dataset_s9_prior_meta_crosswalk.csv`: Cross-check of prior generative-AI learning meta-analyses against our 252-study corpus.
- `results/`: Exported CHE-CR2 summary tables including retention ratios (`table_s5c_retention_ratios.csv`), multilevel pseudo-R2 (`table_s5a_multilevel_pseudo_r2.csv`), 95% prediction intervals (`table_s5d_prediction_intervals.csv`), Holm-Bonferroni confirmatory adjustments (`table_s5e_holm_multiplicity.csv`), delegation gradient estimates (`table_s7a_delegation_gradient_estimates.csv`), model generation estimates (`table_s7b_model_generation_estimates.csv`), multiverse outputs (`multiverse_specs_v4.csv`), and complete 4-chain high-ESS RoBMA-PSMA 4.0.0 JAGS output (`robma_psma_high_ess_summary_v4.txt`). The full saved binary model object (`robma_psma_high_ess_v4.rds`, 140.5 MB) is attached as a Release asset under Release `v1.0` (`https://github.com/lucher777/genai-learning-retention-meta/releases/tag/v1.0`) with its SHA-256 checksum recorded in `MANIFEST_SHA256.txt`.
- `figures/`: Publication-ready vector PDF figures (`fig1` to `fig3`, `fig_ed1`, `fig_ed2`, `supp_fig1`).
- `protocols/`: PRISMA-S 16-item search reporting checklist (`prisma_s_search_reporting_checklist.md`).
- `code/`: Reproducible R verification script (`reproduce_all_models.R`).

## Coding and Verification Summary

Full-text coding, effect-size extraction, and extended audits were completed and 100% verified against original PDFs by specialists in educational technology, supplemented by independent blind double-coding of a stratified 25% sample (n = 63/252), as detailed in the manuscript Methods and Supplementary Section S2.

## Integrity Verification

Every file in this package is listed with its SHA-256 checksum in `MANIFEST_SHA256.txt`.
