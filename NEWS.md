# geneticValidity (development version)

- `validity_axes()` results carry a `"sources"` attribute with the Zenodo record, file and MD5 of each prediction set used, so results from future releases of ML-GPS or RareGPS can be told apart. Values are unchanged.
- DESCRIPTION states `Depends: R (>= 4.0.0)` (needed for `tools::R_user_dir()`).
- CI: R-CMD-check also runs on R-devel and the previous R release; the pkgdown deploy action moves to a Node 24 version; a weekly job reports new versions of the Zenodo prediction records.

# geneticValidity 0.1.1

- Functions renamed to match the package: `validity_axes()` (was `target_axes()`), `validity_fetch()` (was `axes_fetch()`) and `validity_sources()` (was `axes_sources()`). Results are unchanged.

# geneticValidity 0.1.0 (released as targetaxes, renamed before use)

- First release. `target_axes()` reports, for gene and disease pairs, genetic target validity (published ML-GPS and RareGPS gene-phecode scores, with their percentiles and training labels) and the historical launch proportion of the matching genetic support group from a `geneticPoS::karim_pos()` result, as separate columns.
- `axes_fetch()` downloads each prediction set once from its Zenodo record, checks the published MD5 checksum and caches the needed columns. `axes_sources()` lists the records.
