bigWig
======

R interface to query UCSC bigWig files.

## Installation

Install from Bioconductor (once accepted):

```r
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
BiocManager::install("bigWig")
```

Install the development version from GitHub:

```r
if (!requireNamespace("remotes", quietly = TRUE))
    install.packages("remotes")
remotes::install_github("guertinlab/bigWig")
```

## Usage

See `vignette("bigWig", package = "bigWig")` for a worked example.

## License

BSD 3-clause. The bundled UCSC jkweb library (`src/jkweb`) is copyright
Jim Kent and Regents of the University of California.

## References

Kent WJ, et al. BigWig and BigBed: enabling browsing of large distributed
data sets. *Bioinformatics*. 2010;26(17):2204-7.
