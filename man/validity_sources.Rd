\name{validity_sources}
\alias{validity_sources}
\title{Prediction sets used for the genetic target validity axis}
\usage{validity_sources()}
\description{Lists each prediction set with its publication, Zenodo record,
file, size, MD5 checksum and licence.}
\value{A data frame with one row per source.}
\examples{
validity_sources()[, c("source", "score", "record_doi", "license")]
}
