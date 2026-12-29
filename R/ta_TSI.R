#' @export
#' @family Momentum Indicators
#'
#' @title True Strength Index
#' @templateVar .title True Strength Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun true_strength_index
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
#' @description
#' \[DESCRIPTION OF THE INDICATOR\]
#'
#' @section Formula:
#' \[DESCRIPTION OF THE FORMULA\]
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param firstSmoothingPeriod ([integer]). Period of the first smoothing, applied to the raw momentum. Defaults to `25`.
#' @param secondSmoothingPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `13`.
#' @template returns
true_strength_index <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("true_strength_index")
}

#' @export
#' @usage NULL
#' @rdname true_strength_index
#'
#' @aliases true_strength_index
TSI <- true_strength_index

#' @export
#' @usage NULL
#' @rdname true_strength_index
#'
#' @aliases true_strength_index
trueStrengthIndex <- true_strength_index

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.default <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	## validate 'formula'-argument
	## if explicitly passed
	if (!missing(formula)) {
		assert_formula(formula)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula = formula,
		formula.default = ~close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_TSI,
		constructed_series[[1]],
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.data.frame <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		true_strength_index.default(
			x = x,
			formula = formula,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.matrix <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		true_strength_index.default(
			x = x,
			formula = formula,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.xts <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	# nocov start
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}
	# nocov end

	as.xts(
		true_strength_index.default(
			x = x,
			formula = formula,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
TSI_lookback <- trueStrengthIndex_lookback <- true_strength_index_lookback <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TSI_lookback,
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.numeric <- function(
	x,
	formula,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	## warn if 'formula' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(formula)) {
		warning("'formula' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## calculate the indicator
	## with bare call to avoid
	## additional copies on univariate
	## output (was as.matrix before)
	x <- .Call(
		C_impl_ta_TSI,
		as.double(x),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (length(x) == 1L) {
		lookback <- attr(x, "lookback")
		x <- x[[1L]]
		attr(x, "lookback") <- lookback
		return(x)
	}

	x
}
