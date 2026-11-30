#
# R interface
#

load.bigWig <- function(filename, udcDir=NULL) {
  if (!is.null(udcDir)) {
    udcDir <- path.expand(udcDir)
  }
  filename <- path.expand(filename)
  # For local files, check existence before passing to C layer
  # (remote URLs starting with http/https/ftp are handled by jkweb's udc)
  if (!grepl("^(https?|ftp)://", filename) && !file.exists(filename))
    stop("bigWig file not found: ", filename)
  res <- .Call(bigWig_load, filename, udcDir)
  if (is.null(res))
    stop("Failed to load bigWig file: ", filename)
  class(res) <- "bigWig"
  return(res)
}

unload.bigWig <- function(bigWig) {
  invisible(.Call(bigWig_unload, bigWig))
}

query.bigWig <- function(bigWig, chrom, start, end, clip = TRUE) {
  if (!any(bigWig$chroms == chrom))
    warning("bigWig does not contain information on chromosome: ", chrom)
  res <- .Call(bigWig_query, bigWig, chrom, start, end, clip)
  if (!is.null(res))
    colnames(res) <- c("start", "end", "value")
  return(res)
}

print.bigWig <- function(x, ...) {
  cat.bool <- function(name, value) {
    cat(" ", name, ": ", sep='')
    if (value)
      cat("yes\n")
    else
      cat("no\n")
  }
  cat("bigWig\n")
  cat(" version:", x$version, "\n")
  cat.bool("isCompressed", x$isCompressed)
  cat.bool("isSwapped", x$isSwapped)
  cat(" primaryDataSize:", prettyNum(x$primaryDataSize, big.mark=','), "\n")
  cat(" primaryIndexSize:", prettyNum(x$primaryIndexSize, big.mark=','), "\n")
  cat(" zoomLevels:", x$zoomLevels, "\n")
  cat(" chromCount:", length(x$chroms), "\n")
  for (i in 1:length(x$chroms))
    cat("    ", x$chroms[i], x$chromSizes[i], "\n")
  cat(" basesCovered:", prettyNum(x$basesCovered, big.mark=','), "\n")
  cat(" mean: ", x$mean, "\n")
  cat(" min: ", x$min, "\n")
  cat(" max: ", x$max, "\n")
  cat(" std: ", x$std, "\n")
  invisible(x)
}
