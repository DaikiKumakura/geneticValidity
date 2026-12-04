validity_sources <- function() {
  data.frame(
    source = c("mlgps", "raregps"),
    score = c("ML-GPS", "RareGPS"),
    phecodes = c(112L, 161L),
    reference = c("Chen et al. (2024) Nat Commun 15:8891. doi:10.1038/s41467-024-53333-y",
                  "Chen et al. (2026) Genome Med 18:83. doi:10.1186/s13073-026-01671-5"),
    record_doi = c("10.5281/zenodo.14905752", "10.5281/zenodo.17689651"),
    file = c("Predictions for all gene-phecode pairs.zip",
             "RareGPS_predictions_20251123.tar.gz"),
    member = c("Final predictions/ML-GPS scores.csv", "./Public/RareGPS_all.csv"),
    size = c(363553384, 157220765),
    md5 = c("89fc3e646120f1c2ba57f2d2b9314af7", "481563001929a3489963321e16d71400"),
    url = c("https://zenodo.org/api/records/14905752/files/Predictions%20for%20all%20gene-phecode%20pairs.zip/content",
            "https://zenodo.org/api/records/17689651/files/RareGPS_predictions_20251123.tar.gz/content"),
    license = "CC BY 4.0",
    stringsAsFactors = FALSE
  )
}


validity_fetch <- function(source = c("mlgps", "raregps"), dir = tools::R_user_dir("geneticValidity", "cache"), quiet = FALSE) {
  source <- match.arg(source)
  info <- validity_sources()[validity_sources()$source == source, ]
  processed <- file.path(dir, paste0(source, "_", info$md5, ".rds"))
  if (file.exists(processed)) return(processed)
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  archive <- file.path(dir, info$file)
  if (!file.exists(archive) || unname(tools::md5sum(archive)) != info$md5) {
    if (!quiet) message("Downloading ", info$score, " predictions (",
                        round(info$size / 2^20), " MB) from ", info$record_doi)
    old <- options(timeout = max(3600, getOption("timeout")))
    on.exit(options(old), add = TRUE)
    utils::download.file(info$url, archive, mode = "wb", quiet = quiet)
  }
  if (unname(tools::md5sum(archive)) != info$md5)
    stop("The downloaded file does not match the MD5 checksum of ", info$record_doi, ".")
  tmp <- tempfile("geneticValidity")
  on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
  if (source == "mlgps") utils::unzip(archive, files = info$member, exdir = tmp)
  else utils::untar(archive, files = info$member, exdir = tmp)
  raw <- utils::read.csv(file.path(tmp, info$member), check.names = FALSE,
                         stringsAsFactors = FALSE, na.strings = c("", "NA"))
  table <- standardize(raw, source)
  saveRDS(table, processed)
  unlink(archive)
  processed
}

standardize <- function(raw, source) {
  if (source == "mlgps") {
    out <- data.frame(gene = raw$Gene, phecode = raw$Phecode, score = raw[["ML-GPS"]],
                      label_indicated = raw[["Any indication"]] == 1,
                      label_max_phase = raw[["Maximum phase"]], stringsAsFactors = FALSE)
  } else {
    out <- data.frame(gene = raw$Gene, phecode = sub(" \\[.*$", "", raw$Phecode),
                      score = raw$RareGPS, label_indicated = raw$Indication == 1,
                      label_max_phase = raw[["Max phase"]], stringsAsFactors = FALSE)
  }
  out <- out[!is.na(out$gene) & !is.na(out$phecode) & !is.na(out$score), ]
  key <- paste(out$gene, out$phecode, sep = "\r")
  if (anyDuplicated(key)) {
    # A gene-phecode pair listed twice with different scores has no single value.
    dup <- key %in% key[duplicated(key)]
    agree <- tapply(out$score[dup], key[dup], function(x) length(unique(x)) == 1L)
    out <- out[!duplicated(key) & !(key %in% names(agree)[!agree]), ]
  }
  # Percentile of each score among all pairs of the same source, as published.
  out$percentile <- stats::ecdf(out$score)(out$score)
  out <- out[order(out$gene, out$phecode), ]
  rownames(out) <- NULL
  out
}
