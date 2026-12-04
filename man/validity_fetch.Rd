\name{validity_fetch}
\alias{validity_fetch}
\title{Download, verify and cache a prediction set}
\usage{validity_fetch(source = c("mlgps", "raregps"),
           dir = tools::R_user_dir("geneticValidity", "cache"), quiet = FALSE)}
\arguments{
\item{source}{"mlgps" or "raregps".}
\item{dir}{Cache directory.}
\item{quiet}{Suppress download messages.}
}
\description{Downloads the prediction archive from its Zenodo record (about
350 MB for ML-GPS and 150 MB for RareGPS), stops if its MD5 checksum differs
from the published one, and keeps gene, phecode, score, the training label
(indication and maximum phase) and the percentile of the score in a cached
RDS file. Later calls reuse the cache.}
\value{The path of the cached RDS file.}
\examples{
\dontrun{
validity_fetch("raregps")
}
}
