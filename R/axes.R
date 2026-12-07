validity_axes <- function(pairs, karim = NULL, sources = c("mlgps", "raregps"),
                        dir = tools::R_user_dir("geneticValidity", "cache")) {
  if (is.character(pairs) && length(pairs) == 1L)
    pairs <- utils::read.delim(pairs, sep = if (grepl("\\.csv$", pairs)) "," else "\t",
                               stringsAsFactors = FALSE)
  if (!is.data.frame(pairs) || !all(c("gene", "phecode") %in% names(pairs)))
    stop("pairs needs columns gene and phecode (phecodeX, e.g. EM_239.1).")
  sources <- match.arg(sources, several.ok = TRUE)
  out <- pairs
  key <- paste(trimws(pairs$gene), trimws(pairs$phecode), sep = "\r")

  # Axis 1: genetic target validity, from the published gene-phecode predictions.
  for (s in sources) {
    ref <- readRDS(validity_fetch(s, dir = dir))
    i <- match(key, paste(ref$gene, ref$phecode, sep = "\r"))
    out[[paste0(s, "_score")]] <- ref$score[i]
    out[[paste0(s, "_percentile")]] <- ref$percentile[i]
    # TRUE: the pair was already an indication in the training labels, so its score is not
    # an independent prediction.
    out[[paste0(s, "_label_indicated")]] <- ref$label_indicated[i]
    out[[paste0(s, "_covered")]] <- trimws(pairs$phecode) %in% ref$phecode
  }

  # Axis 2: historical clinical success of the matching genetic support group (geneticPoS).
  out$pos_status <- NA_character_
  out$pos_reference_id <- NA_character_
  out$pos_historical_launch_rate <- NA_real_
  if (!is.null(karim)) {
    cand <- karim$candidates
    if (is.null(cand) || !all(c("target_id", "indication_id", "status") %in% names(cand)))
      stop("karim must be the result of geneticPoS::karim_pos().")
    if (!"indication_id" %in% names(pairs))
      stop("pairs needs indication_id (MeSH ID) to attach the geneticPoS result.")
    pos_key <- paste(cand$target_id, cand$indication_id, sep = "\r")
    pair_key <- paste(trimws(pairs$gene), trimws(pairs$indication_id), sep = "\r")
    for (j in seq_len(nrow(out))) {
      rows <- which(pos_key == pair_key[j])
      if (!length(rows)) next
      out$pos_status[j] <- paste(sort(unique(cand$status[rows])), collapse = "; ")
      supported <- rows[cand$reference_group[rows] %in% "supported"]
      if (length(supported)) {
        out$pos_reference_id[j] <- cand$reference_id[supported[1L]]
        out$pos_historical_launch_rate[j] <- cand$historical_launch_rate[supported[1L]]
      }
    }
  }
  # Record which published prediction files the scores came from.
  attr(out, "sources") <- validity_sources()[match(sources, validity_sources()$source),
                                             c("source", "record_doi", "file", "md5")]
  out
}
