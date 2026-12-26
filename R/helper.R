## script - helper functions
## shared utilities for indicators

## ---- operators ----

## null-coalescing operator
## returns y when x is NULL
`%nn%` <- function(x, y) if (is.null(x)) y else x

fwhich <- function(
	x,
	n = Inf,
	fromLast = FALSE
) {
	## input validation
	if (!is.logical(x)) {
		stop(
			"'x' has to be <logical>"
		)
	}

	if (!is.numeric(n)) {
		stop(
			"'n' has to be <numeric>"
		)
	}

	if (!is.logical(fromLast)) {
		stop(
			"'fromLast' has to be <logical>"
		)
	}

	## determine
	if (is.infinite(n)) {
		n <- length(x)
	} else {
		if (length(x) < n) {
			stop("'n' has to be less than or equal to 'x'")
		}
	}

	## pass the values
	.Call(
		C_impl_which,
		x,
		as.integer(n),
		as.logical(fromLast)
	)
}

#' @export
`[[.ta_series` <- function(x, i, ...) {
	x[, i]
}
