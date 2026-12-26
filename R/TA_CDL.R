## script: TA_CDL-methods
## objective:
##	Introduce methods for <TA_CDL>-class objects that makes
##  the candlestick interface a first-class interface.
## TODO:
##	- Optimize which + condtions so the evaluation is done
##    on the needed range; which(x != 0) goes through the entirety
##    x but realistically it should stop at the first N.
##	  It would require a low-level routine.
## author: Serkan Korkmaz
#' @family Utility
#' @export
summary.TA_CDL <- function(x) {
	## Summarising Candlestick Patterns
	##	tally: Identified candles (The count of unique values)
	##	first: The first identified candle
	##  last:  the last identified candle
	pattern_name <- colnames(x)[1]

	## coecve to <data.frame> unless its
	## a list or TA-object
	if (!inherits(x, "TA") || !(typeof(x) == 'list')) {
		x <- as.data.frame(
			x
		)
	}

	tally <- sum(
		x[[1]] != 0,
		na.rm = TRUE
	)
	first_idx <- list(
		idx = which.min(
			x[[1]] != 0
		),
		label = x[
			which.min(
				x[[1]] != 0
			),
			,
			drop = FALSE
		]
	)
	last_idx <- list(
		idx = which.max(
			x[[1]] != 0
		),
		label = x[
			which.max(
				x[[1]] != 0
			),
			,
			drop = FALSE
		]
	)
	all_idx <- list(
		idx = which(
			x[[1]] != 0
		),
		label = x[
			which(
				x[[1]] != 0
			),
			,
			drop = FALSE
		]
	)

	## final list with <class>
	## NOTE: 'lm.summary' does the same
	structure(
		list(
			pattern = pattern_name,
			tally = tally,
			first_idx = first_idx,
			last_idx = last_idx
		),
		class = "summary.TA_CDL"
	)
}

#' @family Utility
#' @export
print.summary.TA_CDL <- function(x) {
	cat("Pattern:\t", x$pattern, "\n")
	cat("Identified:\t", x$tally)

	cat("\n  - First:\t", (x$first$idx))
	cat("\n  - Last:\t", (x$last$idx))
	cat("\n")
	return(
		invisible(x)
	)
}


## extractors:
##  extract:	extract all pattern occurrences
##	first/last: first and last occurrence of a pattern both a wrapper of extract and head/tail

#' @title Extract First N occurrences
#'
#' @rdname extract
#' @family Utility
#' @export
first <- function(x, n = 1L, positive, ...) {
	UseMethod("first")
}

#' @usage NULL
#' @rdname extract
#' @family Utility
#' @export
first.default <- function(x, n = 1L, positive, ...) {
	stop("Not implemented")
}

#' @usage NULL
#' @rdname extract
#' @family Utility
#' @export
first.TA_CDL <- function(x, n = 1L, positive, ...) {
	## always sort the data
	## so last/first are invariant
	## to upstream order of the data (from last to first, or from first to last)
	x <- sort(
		x = extract(
			x = x,
			positive = positive
		)
	)

	utils::head(
		x = x,
		n = n
	)
}

#' @title Extract Last N occurrences
#'
#' @rdname extract
#' @family Utility
#' @export
last <- function(x, n = 1L, positive, ...) {
	UseMethod("last")
}

#' @usage NULL
#' @rdname extract
#' @family Utility
#' @export
last.default <- function(x, n = 1L, positive, ...) {
	stop("Not implemented")
}

#' @usage NULL
#' @rdname extract
#' @family Utility
#' @export
last.TA_CDL <- function(x, n = 1L, positive, ...) {
	## always sort the data
	## so last/first are invariant
	## to upstream order of the data (from last to first, or from first to last)
	x <- sort(
		x = extract(
			x = x,
			positive = positive
		)
	)

	utils::tail(
		x = x,
		n = n
	)
}

#' @title Extract Identified Patterns
#'
#' @description
#' Helpers for <TA_CDL>-class objects built on [which]-, [tail]- and [head]-functions.
#' The helpers extracts the location of the identified patters.
#'
#' @param x (<[TA_CDL]>) A 1-dimensional <[TA_CDL]>-object.
#' @param positive (<[logical]>) An optional [logical]-vector of [length] 1. If [TRUE] it will return the location of bullish signals, bearish otherwise.
#' @param n (<[integer]>) The number of identified patterns returned (See example)
#' @param ... Currently unused, only added for future compatibility.
#'
#' @example man/examples/extract-example.R
#'
#' @returns
#' An [integer]-vector
#' @family Utility
#' @export
extract <- function(x, positive, ...) {
	UseMethod("extract")
}

#' @usage NULL
#' @family Utility
#' @export
extract.default <- function(x, positive, ...) {
	stop("Not implemented")
}

#' @usage NULL
#' @family Utility
#' @export
extract.TA_CDL <- function(x, positive, ...) {
	## coecve to <data.frame> unless its
	## a list or TA-object
	if (!inherits(x, "TA") || !(typeof(x) == 'list')) {
		x <- as.data.frame(
			x
		)
	}

	if (missing(positive)) {
		idx <- which(
			x[[1]] != 0,
			useNames = FALSE
		)
	} else {
		idx <- if (positive) {
			which(
				x[[1]] > 0,
				useNames = FALSE
			)
		} else {
			which(
				x[[1]] < 0,
				useNames = FALSE
			)
		}
	}

	## return values
	return(idx)
}

#' @export
`[.TA_CDL` <- function(x, i, j, drop = FALSE, ...) {
	if (!missing(i) && is.call(substitute(i))) {
		columns <- intersect(
			all.vars(substitute(i)),
			colnames(x)
		)

		if (length(columns) > 0L) {
			mask <- lapply(
				stats::setNames(nm = columns),
				function(column) {
					structure(
						x[, column],
						class = oldClass(x)
					)
				}
			)
			i <- eval(substitute(i), mask, parent.frame())
		}
	}

	if ((nargs()) < 3L) {
		return(x[i, ])
	}

	NextMethod(drop = drop)
}
