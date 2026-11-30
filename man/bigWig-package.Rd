\name{bigWig-package}
\alias{bigWig-package}
\docType{package}
\title{R Interface to Query UCSC BigWig Files}
\description{R interface to query UCSC bigWig files. The C implementation
  relies on the UCSC Genome Browser jkweb library and supports both local
  files and remote files via HTTP/FTP. Functions are provided for
  base-pair and probe resolution queries, metaprofile computation, and
  mappability correction.
}
\details{
BigWig files should be loaded with \code{\link{load.bigWig}} and then
queried with \code{\link{query.bigWig}} and related functions.
See the vignette for a worked example:
\code{vignette("bigWig", package = "bigWig")}.
}
\author{
Andre L. Martins, Michael J. Guertin. The jkweb library in
\file{src/jkweb} is by Jim Kent, copyright Jim Kent and Regents of
the University of California.

Maintainer: Michael J. Guertin \email{guertin@uchc.edu}
}
\references{
Kent WJ, Zweig AS, Barber G, Hinrichs AS, Karolchik D. BigWig and BigBed:
enabling browsing of large distributed data sets. \emph{Bioinformatics}.
2010;26(17):2204--7.
}
\keyword{package}
