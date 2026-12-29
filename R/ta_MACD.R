#' @export
#' @family Momentum Indicators
#'
#' @title Moving Average Convergence/Divergence
#' @templateVar .title Moving Average Convergence/Divergence
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun moving_average_convergence_divergence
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
#' @param fastPeriod ([integer]). Period of the fast MA. Defaults to `12`.
#' @param slowPeriod ([integer]). Period of the slow MA. Defaults to `26`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @template returns
moving_average_convergence_divergence <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("moving_average_convergence_divergence")
}

#' @export
#' @usage NULL
#' @rdname moving_average_convergence_divergence
#'
#' @aliases moving_average_convergence_divergence
MACD <- moving_average_convergence_divergence

#' @export
#' @usage NULL
#' @rdname moving_average_convergence_divergence
#'
#' @aliases moving_average_convergence_divergence
movingAverageConvergenceDivergence <- moving_average_convergence_divergence

#' @usage NULL
#' @aliases moving_average_convergence_divergence
#'
#' @export
moving_average_convergence_divergence.default <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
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
		C_impl_ta_MACD,
		constructed_series[[1]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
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
#' @aliases moving_average_convergence_divergence
#'
#' @export
moving_average_convergence_divergence.data.frame <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases moving_average_convergence_divergence
#'
#' @export
moving_average_convergence_divergence.matrix <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases moving_average_convergence_divergence
#'
#' @export
moving_average_convergence_divergence.xts <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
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
		moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MACD_lookback <- movingAverageConvergenceDivergence_lookback <- moving_average_convergence_divergence_lookback <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MACD_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases moving_average_convergence_divergence
#'
#' @export
moving_average_convergence_divergence.numeric <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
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
		C_impl_ta_MACD,
		as.double(x),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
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
