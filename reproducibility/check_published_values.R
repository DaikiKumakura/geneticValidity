# Downloads both prediction sets (about 500 MB) and checks values against the published files.
library(geneticValidity)
pairs <- data.frame(gene = c("PCSK9", "APOB", "MYH7", "SOD1", "IL23R"),
                    phecode = c("EM_239.1", "EM_239.1", "CV_414.1", "NS_323.3", "GI_522.11"))
r <- validity_axes(pairs)
stopifnot(abs(r$mlgps_score[1] - 0.7806576393375491) < 1e-12,
          abs(r$mlgps_score[2] - 0.7824078468314619) < 1e-12,
          r$raregps_score[3] == 0.577, r$raregps_score[4] == 0.551,
          r$mlgps_label_indicated[1], is.na(r$mlgps_score[5]), !r$mlgps_covered[5],
          nrow(readRDS(validity_fetch("mlgps"))) == 2362724L,
          nrow(readRDS(validity_fetch("raregps"))) == 3021965L)
print(r[c("gene", "phecode", "mlgps_score", "mlgps_percentile", "raregps_score", "raregps_percentile")],
      row.names = FALSE)
