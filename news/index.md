# Changelog

## geneticValidity 0.1.0

- First release.
  [`target_axes()`](https://daikikumakura.github.io/geneticValidity/reference/target_axes.md)
  reports, for gene and disease pairs, genetic target validity
  (published ML-GPS and RareGPS gene-phecode scores, with their
  percentiles and training labels) and the historical launch proportion
  of the matching genetic support group from a
  [`geneticPoS::karim_pos()`](https://rdrr.io/pkg/geneticPoS/man/karim_pos.html)
  result, as separate columns.
- [`axes_fetch()`](https://daikikumakura.github.io/geneticValidity/reference/axes_fetch.md)
  downloads each prediction set once from its Zenodo record, checks the
  published MD5 checksum and caches the needed columns.
  [`axes_sources()`](https://daikikumakura.github.io/geneticValidity/reference/axes_sources.md)
  lists the records.
