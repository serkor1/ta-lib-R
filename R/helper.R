## script - helper functions
## shared utilities for indicators

## ---- operators ----

## null-coalescing operator
## returns y when x is NULL
`%nn%` <- function(x, y) if (is.null(x)) y else x

#' @export
`[[.ta_series` <- function(x, i, ...) {
	x[, i]
}
