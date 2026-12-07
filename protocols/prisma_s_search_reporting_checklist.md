# PRISMA-S (2021) Literature Search Reporting Checklist

> Strictly aligned with Rethlefsen et al. (2021, *Syst. Rev.*, 10:39; `10.1186/s13643-020-01542-z`). Every database, interface, query string, date window, record count, and limitation below is audited directly against the archived query logs in this repository.

## Section 1: Information Sources and Methods

- **Item 1 (Database names)**:
  - Wave 1 (consolidated base corpus through 2026-10-06): OpenAlex REST API, targeted Web/arXiv search, plus backward reference mining of published syntheses (`10.1111/jcal.70117`, `10.3390/educsci16060816`, and arXiv `2509.22725`, `2605.04779`, `2607.08849`) merged with a locked prior 80-study empirical corpus.
  - Wave 2 (structured 4-database update, 2026-09-25 to 2026-12-05): **OpenAlex** (18 queries, 3,222 records fetched), **arXiv** (3 queries, 163 records), **ERIC** (2 queries, 82 records), and **PubMed** (1 query, 63 records); total 3,530 raw records -> 2,317 unique new records after deduplication against Wave 1 and internal DOI/title matching.
- **Item 2 (Multi-database searching)**: Each database was queried independently through its native API (`api.openalex.org`, `export.arxiv.org/api/query`, `api.ies.ed.gov/eric/`, `eutils.ncbi.nlm.nih.gov/entrez/eutils/`). No federated aggregator platform was used.
- **Item 3 (Study registries)**: No clinical-trial registry (e.g., ClinicalTrials.gov, AEA RCT Registry) was systematically searched in Waves 1-2; noted transparently as a coverage limitation.
- **Item 4 (Online resources and browsing)**: Targeted web searches (12 queries in Wave 1) and legal open-access repository supplementation (querying OpenAlex OA links, arXiv, ERIC PDFs, Europe PMC XML, Springer Nature / Wiley TDM, and institutional repositories without bypassing paywalls or anti-bot gates), recovering 19 additional full-text PDFs (raising Wave 2 full-text retrieval from 107/148 [72.3%] to 126/148 [85.1%]).
- **Item 5 (Citation searching)**: Backward reference mining in Wave 1 (505 reference records across 5 syntheses, yielding 36 new candidates) plus forward OpenAlex citation tracking (2026-12-07) on four landmark anchor articles (Bastani et al. 2025 *PNAS*; Wiles et al. 2026 *NHB*; Berger et al. 2026 *PNAS*; Vaccaro et al. 2024 *NHB*) to audit recent coverage.
- **Item 6 (Contacts)**: Corresponding-author metadata for T4 (unreported test-time AI status) studies were compiled for transparency and audit tracking.
- **Item 7 (Other methods -- institutional database expansion)**: Scopus, Web of Science Core Collection, and APA PsycINFO were not accessible via automated public API in Waves 1-2. Standardized institutional Boolean export queries are provided in Section 4 below for independent replication or future library-access updates.

## Section 2: Search Strategies

- **Item 8 (Full search strategies)**:
  - **Wave 1 OpenAlex (39 queries, 2026-10-06, top 50/query)** and 12 WebSearch queries: verbatim log stored in `[archived_in_osf_code_and_data]`.
  - **Wave 2 OpenAlex (18 queries, window `2026-09-25..2026-12-05`, capped at 200 results/query sorted by relevance)**: verbatim strings in `[archived_in_osf_code_and_data]` (rows 2–19; 3,222 records fetched).
  - **Wave 2 arXiv (3 Boolean queries, `submittedDate:[202609250000 TO 202612052359]`, 163 records)**:
    1. `((ti:LLM OR ti:"large language model" OR ti:ChatGPT OR ti:"generative AI" OR ti:"AI tutor") AND (abs:students OR abs:learners OR abs:learning) AND (abs:randomized OR abs:experiment OR abs:"control group"))` (100 hits)
    2. `((abs:"without AI" OR abs:unassisted OR abs:"cognitive offloading" OR abs:scaffolding OR abs:guardrails) AND (abs:LLM OR abs:ChatGPT OR abs:"generative AI") AND (abs:learning OR abs:students OR abs:retention OR abs:transfer))` (57 hits)
    3. `((abs:"AI feedback" OR abs:"AI tutor" OR abs:"LLM tutor" OR abs:"simulated patient") AND (abs:randomized OR abs:RCT OR abs:controlled) AND (abs:students OR abs:learning))` (6 hits)
  - **Wave 2 PubMed (1 Boolean query, `2026/09/25[dp] : 2026/12/05[dp]`, 63 records)**:
    - `("ChatGPT"[tiab] OR "generative AI"[tiab] OR "generative artificial intelligence"[tiab] OR "large language model"[tiab] OR "large language models"[tiab] OR "GPT-4"[tiab]) AND ("students"[tiab] OR "learners"[tiab] OR "medical education"[tiab] OR "nursing education"[tiab] OR "OSCE"[tiab]) AND ("randomized"[tiab] OR "randomised"[tiab] OR "quasi-experimental"[tiab] OR "control group"[tiab])`
  - **Wave 2 ERIC (2 Boolean queries, `publicationdateyear:2026`, 82 records)**:
    1. `("ChatGPT" OR "generative AI" OR "large language model") AND ("randomized" OR "experimental group" OR "quasi-experimental")` (71 hits)
    2. `("AI tutor" OR "AI feedback" OR "AI scaffolding") AND ("control group" OR "posttest" OR "randomized")` (11 hits)
- **Item 9 (Limits and restrictions)**: Date windows as above; Wave 1 primary pool retained English full texts plus 1 Chinese peer-reviewed static AI-material RCT (DOI: `10.12139/j.1672-0628.2026.03.013`, explicitly sensitivity-tested in Table S4d), excluding 8 additional Chinese records from an earlier local archive to maintain international-database consistency. Peer-reviewed articles and preprints/working papers were both retained and explicitly stratified in publication-status sensitivity analyses (Table S4b).
- **Item 10 (Search filters -- rule-based prefilter transparency)**: In Wave 2, a 4-rule deterministic regex prefilter (`RE_REV`, `RE_GENAI`, `RE_EXP`, `RE_EDU`) narrowed 2,317 unique records to 232 candidates for independent dual title/abstract screening (removing 2,085 records). A fixed-seed (`seed = 20261206`) stratified 200-record recall audit estimated 97.5% specificity and a **2.5% false-negative rate (5/200; Clopper-Pearson 95% CI [0.8%, 5.7%])** caused by singular/word-boundary regex constraints (`chatbot\b`, `randomiz\b`, `high school\b`). Full human screening without regex prefiltering is noted as a recommended priority for future updates.
- **Item 11 (Prior work)**: Wave 1 consolidated an earlier locked 80-study human-AI empirical corpus and added local re-screening (+42) and external OpenAlex/citation search (+4), reaching 126 unique full texts. Because earliest upstream database hits for the inherited 80-study seed are historical, Wave 1 and Wave 2 are reported transparently as a dual-track PRISMA 2020 flow diagram without fabricating legacy database denominators.
- **Item 12 (Updates)**: Wave 2 updated the search from 2026-09-25 through 2026-12-05; open-access supplementation ran on 2026-12-06; forward citation tracking ran on 2026-12-07.

## Section 3: Peer Review, Record Management, and Screening Provenance

- **Item 13 (Dates of searches)**: Wave 1 external queries: 2026-10-06; Wave 2 four-database update: 2026-12-05; OA full-text supplementation: 2026-12-06; forward citation audit: 2026-12-07.
- **Item 14 (Peer review of search strategies)**: Formal PRESS peer review by an academic librarian has not yet been conducted (flagged in limitations).
- **Item 15 (Total records)**: Wave 1 full texts assessed = 126; Wave 2 raw = 3,530 → deduplicated new = 2,317 → prefilter passed = 232 → dual title/abstract screen advanced = 148 → full texts retrieved = 126 (107 initial + 19 OA supplement; 22 unretrieved paywalled/dead-link). Combined full texts assessed = **252** (0 overlap).
- **Item 16 (Deduplication & screening)**: Deduplication combined normalized DOI exact matching and normalized title similarity against Wave 1 and within Wave 2. Independent dual screening and full-text coding/verification procedures are detailed in the manuscript Methods and Supplementary Section S2.

## Section 4: Ready-to-Run Institutional Database Queries (Scopus, WoS, PsycINFO)

For institutional library export prior to final submission (date range: `2022-11-30` to current date; export RIS/CSV with abstracts):

1. **Scopus (Advanced Search)**:
   ```
   TITLE-ABS-KEY ( ( "ChatGPT" OR "GPT-3.5" OR "GPT-4*" OR "GPT-5*" OR "generative AI" OR "generative artificial intelligence" OR "large language model*" OR "Claude" OR "Gemini" OR "DeepSeek" OR "GitHub Copilot" OR "AI tutor*" ) AND ( "student*" OR "learner*" OR "undergraduate*" OR "pupil*" OR "trainee*" OR "classroom" OR "curriculum" OR "medical education" OR "nursing education" ) AND ( "randomiz*" OR "randomis*" OR "RCT" OR "quasi-experiment*" OR "control group" OR "controlled trial" OR "between-subject*" OR "within-subject*" OR "crossover" OR "field experiment" ) ) AND PUBYEAR > 2022 AND NOT DOCTYPE ( re OR ed OR le OR no )
   ```
2. **Web of Science Core Collection (TS = Topic)**:
   ```
   TS=(("ChatGPT" OR "GPT-3.5" OR "GPT-4*" OR "GPT-5*" OR "generative AI" OR "generative artificial intelligence" OR "large language model*" OR "Claude" OR "Gemini" OR "DeepSeek" OR "GitHub Copilot" OR "AI tutor*") AND ("student*" OR "learner*" OR "undergraduate*" OR "pupil*" OR "trainee*" OR "classroom" OR "curriculum" OR "medical education" OR "nursing education") AND ("randomiz*" OR "randomis*" OR "RCT" OR "quasi-experiment*" OR "control group" OR "controlled trial" OR "between-subject*" OR "within-subject*" OR "crossover" OR "field experiment")) AND PY=(2023-2026)
   ```
3. **APA PsycINFO (EBSCOhost / Ovid)**:
   ```
   (TI ("ChatGPT" OR "generative AI" OR "generative artificial intelligence" OR "large language model*" OR "GPT-4*" OR "AI tutor*") OR AB ("ChatGPT" OR "generative AI" OR "generative artificial intelligence" OR "large language model*" OR "GPT-4*" OR "AI tutor*")) AND (TI ("student*" OR "learner*" OR "learning" OR "training" OR "education*" OR "exam*" OR "skill*") OR AB ("student*" OR "learner*" OR "learning" OR "training" OR "education*" OR "exam*" OR "skill*")) AND (TI ("randomiz*" OR "randomis*" OR "RCT" OR "quasi-experiment*" OR "control group" OR "controlled trial" OR "experiment*") OR AB ("randomiz*" OR "randomis*" OR "RCT" OR "quasi-experiment*" OR "control group" OR "controlled trial" OR "experiment*"))
   ```
