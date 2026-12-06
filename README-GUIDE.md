# geneticValidity guide

[Back to
README](https://daikikumakura.github.io/geneticValidity/README.md) ·
[Package website](https://daikikumakura.github.io/geneticValidity/)

## Reading the columns

| Column | Meaning |
|----|----|
| `<source>_score`, `<source>_percentile` | Published score and its percentile among all pairs of that source |
| `<source>_label_indicated` | The pair was already an indication in that source’s training labels: its score is not an independent prediction |
| `<source>_covered` | The phecode belongs to that source; `FALSE` means “not scored”, not “low score” |
| `pos_status`, `pos_historical_launch_rate` | geneticPoS verdicts for the gene and indication, and the launch proportion of the support group when it applies |

phecodeX and MeSH are not mapped to each other: supply both IDs. ML-GPS
covers 112 common chronic disease phecodes and RareGPS 161 uncommon and
rare ones.

## Limitations

- The scores were trained to recognise gene–phecode pairs with a drug
  indication at any phase. They are not probabilities of approval, and
  most of their validation comes from their developers.
- The launch proportion is a past group outcome, not a probability for
  the pair.
- The original genetic priority score (Duffy et al. 2024) is not
  included; see
  [DATA_SOURCES.md](https://daikikumakura.github.io/geneticValidity/DATA_SOURCES.md).
- `reproducibility/check_published_values.R` checks returned values
  against the published files.

## Data sources

Score sources, versions and licenses:
[DATA_SOURCES.md](https://daikikumakura.github.io/geneticValidity/DATA_SOURCES.md).
Change history:
[NEWS.md](https://daikikumakura.github.io/geneticValidity/NEWS.md).
