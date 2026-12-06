# geneticValidity

<!-- badges: start -->
[![R-CMD-check](https://github.com/DaikiKumakura/geneticValidity/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/DaikiKumakura/geneticValidity/actions/workflows/R-CMD-check.yaml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24814770.svg)](https://doi.org/10.5281/zenodo.24814770)
<!-- badges: end -->

`geneticValidity` reports two things about a gene and a disease, side by side and never merged into one number:

1. **Genetic target validity**: the published [ML-GPS](https://doi.org/10.1038/s41467-024-53333-y) and
   [RareGPS](https://doi.org/10.1186/s13073-026-01671-5) scores of the gene–phecode pair, with their percentile.
2. **Historical clinical success**: the phase I to launch proportion of the genetic support group that the pair
   falls into in [geneticPoS](https://github.com/DaikiKumakura/geneticPoS).

A target can be strongly supported by genetics and still sit in an area where drugs rarely launch, or the
reverse. Keeping the two apart makes that visible.

## Installation

```r
install.packages("geneticValidity", repos = c("https://daikikumakura.r-universe.dev", "https://cloud.r-project.org"))
# or
# remotes::install_github("DaikiKumakura/geneticValidity")
```

## Example

```r
library(geneticValidity)
pairs <- data.frame(gene = c("PCSK9", "MYH7", "IL23R"),
                    phecode = c("EM_239.1", "CV_414.1", "GI_522.11"))
validity_axes(pairs)   # downloads the predictions once (about 500 MB) and caches them
```

```text
   gene   phecode mlgps_score mlgps_percentile mlgps_label_indicated mlgps_covered raregps_score ...
1 PCSK9  EM_239.1   0.7806576        0.9999992                  TRUE          TRUE            NA
2  MYH7  CV_414.1   0.5969981        0.9997871                  TRUE          TRUE         0.577
3 IL23R GI_522.11          NA               NA                    NA         FALSE            NA
```

To add the clinical axis, give the MeSH ID of the indication and a `geneticPoS::karim_pos()` result:

```r
pairs$indication_id <- c("D006937", "D009202", "D003424")
k <- geneticPoS::karim_pos(mr, coloc)          # your MR and coloc results
validity_axes(pairs, karim = k)[, c("gene", "mlgps_score", "pos_status", "pos_historical_launch_rate")]
```

## Documentation

- [Package website](https://daikikumakura.github.io/geneticValidity/) (reference and articles)
- [README-GUIDE.md](README-GUIDE.md): meaning of every output column, coverage and full limitations

## Limitations

- The scores recognise gene–phecode pairs with a drug indication at any phase; they are not probabilities of approval.
- The launch proportion is a past group outcome, not a probability for the pair.
- Details: [README-GUIDE.md](README-GUIDE.md#limitations).

## Citation

Kumakura, D. (2026). *geneticValidity* [Computer software]. Zenodo. [https://doi.org/10.5281/zenodo.24814770](https://doi.org/10.5281/zenodo.24814770)

Cite this package (`citation("geneticValidity")`, [`CITATION.cff`](CITATION.cff)) and the publications of the scores
you use, listed in [DATA_SOURCES.md](DATA_SOURCES.md). This package is not affiliated with their authors.

## License

GPL-3 for the code. The predictions are downloaded from their records under CC BY 4.0.
