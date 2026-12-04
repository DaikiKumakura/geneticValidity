\name{axes_sources}
\alias{axes_sources}
\title{Prediction sets used for the genetic target validity axis}
\usage{axes_sources()}
\description{Lists each prediction set with its publication, Zenodo record,
file, size, MD5 checksum and licence.}
\value{A data frame with one row per source.}
\examples{
axes_sources()[, c("source", "score", "record_doi", "license")]
}
