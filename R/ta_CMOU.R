#' @export
#' @family Momentum Indicators
#'
#' @title Chande Momentum Oscillator (Unsmoothed)
#' @templateVar .title Chande Momentum Oscillator (Unsmoothed)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun unsmoothed_chande_momentum_oscillator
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
#'
#' @template returns
unsmoothed_chande_momentum_oscillator <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("unsmoothed_chande_momentum_oscillator")
}

#' @export
#' @usage NULL
#' @rdname unsmoothed_chande_momentum_oscillator
#'
#' @aliases unsmoothed_chande_momentum_oscillator
CMOU <- unsmoothed_chande_momentum_oscillator

#' @export
#' @usage NULL
#' @rdname unsmoothed_chande_momentum_oscillator
#'
#' @aliases unsmoothed_chande_momentum_oscillator
unsmoothedChandeMomentumOscillator <- unsmoothed_chande_momentum_oscillator

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.default <- function(
	x,
	formula,
	timePeriod = 14,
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
		C_impl_ta_CMOU,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		unsmoothed_chande_momentum_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		unsmoothed_chande_momentum_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.xts <- function(
	x,
	formula,
	timePeriod = 14,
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
		unsmoothed_chande_momentum_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CMOU_lookback <- unsmoothedChandeMomentumOscillator_lookback <- unsmoothed_chande_momentum_oscillator_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CMOU_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.numeric <- function(
	x,
	formula,
	timePeriod = 14,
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
		C_impl_ta_CMOU,
		as.double(x),
		as.integer(timePeriod),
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
