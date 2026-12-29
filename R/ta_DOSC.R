#' @export
#' @family Momentum Indicators
#'
#' @title Derivative Oscillator
#' @templateVar .title Derivative Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun derivative_oscillator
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
#' @param firstSmoothingPeriod ([integer]). Period of the first smoothing, applied to the RSI. Defaults to `5`.
#' @param secondSmoothingPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `3`.
#' @param signalPeriod ([integer]). Period of the simple average subtracted from the smoothed line. Defaults to `9`.
#' @template returns
derivative_oscillator <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("derivative_oscillator")
}

#' @export
#' @usage NULL
#' @rdname derivative_oscillator
#'
#' @aliases derivative_oscillator
DOSC <- derivative_oscillator

#' @export
#' @usage NULL
#' @rdname derivative_oscillator
#'
#' @aliases derivative_oscillator
derivativeOscillator <- derivative_oscillator

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.default <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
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
		C_impl_ta_DOSC,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		derivative_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		derivative_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.xts <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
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
		derivative_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
DOSC_lookback <- derivativeOscillator_lookback <- derivative_oscillator_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_DOSC_lookback,
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.numeric <- function(
	x,
	formula,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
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
		C_impl_ta_DOSC,
		as.double(x),
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod),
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
