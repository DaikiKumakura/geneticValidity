library(geneticValidity)
stopifnot(setequal(getNamespaceExports("geneticValidity"), c("validity_axes", "validity_sources", "validity_fetch")))
src <- validity_sources()
stopifnot(identical(src$source, c("mlgps", "raregps")), all(nchar(src$md5) == 32L))

# Offline fixtures in the processed layout, cached under the names validity_fetch() looks for.
dir <- tempfile("cache"); dir.create(dir)
std <- getFromNamespace("standardize", "geneticValidity")
ml_raw <- data.frame(Gene = c("PCSK9", "LDLR", "APOB", "PCSK9", "DUP", "DUP"),
                     Phecode = c("EM_239.1", "EM_239.1", "EM_239.1", "CV_401.1", "EM_239.1", "EM_239.1"),
                     `ML-GPS` = c(.78, .78, .70, .10, .5, .6),
                     `Any indication` = c(1, 0, 1, 0, 0, 0),
                     `Maximum phase` = c(4, 0, 4, 0, 0, 0), check.names = FALSE)
ml <- std(ml_raw, "mlgps")
stopifnot(!"DUP" %in% ml$gene, nrow(ml) == 4L, max(ml$percentile) == 1)
saveRDS(ml, file.path(dir, paste0("mlgps_", src$md5[1], ".rds")))
rare_raw <- data.frame(Gene = c("SOD1", "PCSK9"),
                       Phecode = c("NS_323.3 [Motor neuron disease]", "GU_580.1 [Acute nephritic syndrome]"),
                       RareGPS = c(.551, .096), Indication = c(1, 1), `Max phase` = c(4, 1),
                       check.names = FALSE)
rare <- std(rare_raw, "raregps")
stopifnot(identical(rare$phecode, c("GU_580.1", "NS_323.3")))
saveRDS(rare, file.path(dir, paste0("raregps_", src$md5[2], ".rds")))
stopifnot(identical(validity_fetch("mlgps", dir = dir), file.path(dir, paste0("mlgps_", src$md5[1], ".rds"))))

pairs <- data.frame(gene = c("PCSK9", "LDLR", "PCSK9", "SOD1"),
                    phecode = c("EM_239.1", "EM_239.1", "XX_000", "NS_323.3"),
                    indication_id = c("D006937", "D006937", "D000001", "D016472"))
r <- validity_axes(pairs, dir = dir)
stopifnot(all.equal(r$mlgps_score, c(.78, .78, NA, NA)),
          identical(r$mlgps_label_indicated, c(TRUE, FALSE, NA, NA)),
          identical(r$mlgps_covered, c(TRUE, TRUE, FALSE, FALSE)),
          identical(r$raregps_covered, c(FALSE, FALSE, FALSE, TRUE)),
          r$raregps_score[4] == .551, all(is.na(r$pos_historical_launch_rate)))

# The clinical axis comes from a geneticPoS result and is never merged with the scores.
karim <- list(candidates = data.frame(
  target_id = c("PCSK9", "PCSK9", "LDLR"), indication_id = c("D006937", "D006937", "D006937"),
  status = c("thresholds_met", "thresholds_not_met", "missing_inputs"),
  reference_group = c("supported", NA, NA),
  reference_id = c("karim2026_v3_fig1a_mr_coloc", NA, NA),
  historical_launch_rate = c(20/39, NA, NA)))
r <- validity_axes(pairs, karim = karim, sources = "mlgps", dir = dir)
stopifnot(identical(attr(r, "sources")$source, "mlgps"), identical(attr(r, "sources")$md5, src$md5[1]))
stopifnot(r$pos_historical_launch_rate[1] == 20/39,
          r$pos_status[1] == "thresholds_met; thresholds_not_met",
          r$pos_status[2] == "missing_inputs", is.na(r$pos_historical_launch_rate[2]),
          is.na(r$pos_status[3]), !"raregps_score" %in% names(r))
stopifnot(inherits(try(validity_axes(pairs[, 1, drop = FALSE], dir = dir), silent = TRUE), "try-error"),
          inherits(try(validity_axes(pairs[, 1:2], karim = karim, dir = dir), silent = TRUE), "try-error"))

if (requireNamespace("geneticPoS", quietly = TRUE)) {
  keys <- data.frame(exposure_id = "P1", outcome_id = "D1", build = "GRCh38", locus_id = "L1")
  mr <- cbind(keys, mr_id = "M1", target_id = "PCSK9", indication_id = "D006937", mr_p = 4e-10,
              l2g_share = .67, l2g_version = "v8", mesh_similarity = .91, measured = TRUE)
  k <- geneticPoS::karim_pos(mr, cbind(keys, coloc_id = "K1", h4 = .93))
  r <- validity_axes(pairs[1, ], karim = k, sources = "mlgps", dir = dir)
  stopifnot(r$pos_historical_launch_rate == k$benchmark$historical_launch_rate[1])
}
