# Data sources

The package ships no prediction data.
[`validity_fetch()`](https://daikikumakura.github.io/geneticValidity/reference/validity_fetch.md)
downloads them from the records below at first use.

| Source | Publication | Record | File (MD5) | Terms |
|----|----|----|----|----|
| ML-GPS | Chen R, Duffy Á, et al. Expanding drug targets for 112 chronic diseases using a machine learning-assisted genetic priority score. *Nat Commun* 15:8891 (2024). [doi:10.1038/s41467-024-53333-y](https://doi.org/10.1038/s41467-024-53333-y) | [10.5281/zenodo.14905752](https://doi.org/10.5281/zenodo.14905752) | `Predictions for all gene-phecode pairs.zip` (89fc3e646120f1c2ba57f2d2b9314af7) | CC BY 4.0 |
| RareGPS | Chen R, Duffy Á, et al. Genetically supported drug target prioritization for rare diseases. *Genome Med* 18:83 (2026). [doi:10.1186/s13073-026-01671-5](https://doi.org/10.1186/s13073-026-01671-5) | [10.5281/zenodo.17689651](https://doi.org/10.5281/zenodo.17689651) | `RareGPS_predictions_20251123.tar.gz` (481563001929a3489963321e16d71400) | CC BY 4.0 |

Kept columns (checked 2026-12-04): ML-GPS `Gene`, `Phecode`, `ML-GPS`,
`Any indication`, `Maximum phase` from
`Final predictions/ML-GPS scores.csv` (2,362,724 pairs, 112 phecodes);
RareGPS `Gene`, `Phecode` (the code before the bracketed name),
`RareGPS`, `Indication`, `Max phase` from `Public/RareGPS_all.csv`
(3,021,965 pairs, 161 phecodes). The only transformation is the
percentile of each score among all pairs of its source. A pair listed
twice with different scores would be dropped; none was found.

The clinical axis comes from
[geneticPoS](https://github.com/DaikiKumakura/geneticPoS), whose sources
are in its own DATA_SOURCES.md.

The original genetic priority score (Duffy et al., *Nat Genet* 56:51–59,
2024) is not included: no terms permitting redistribution of its full
score table were found. The side effect genetic priority score (SE-GPS;
Duffy et al., *Nat Commun* 2025; Zenodo 15334136) is not included
either: it predicts side effect risk rather than target validity, its
record holds the input features (including indicators derived from HGMD
and OMIM) rather than a final score table, and using it would mean
recomputing the model. This package is not affiliated with the authors
of the scores.
