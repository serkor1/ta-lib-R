#' @export
#' @family Momentum Indicators
#'
#' @title Moving Average Convergence/Divergence Fix 12/26
#' @templateVar .title Moving Average Convergence/Divergence Fix 12/26
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun fixed_moving_average_convergence_divergence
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
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @template returns
fixed_moving_average_convergence_divergence <- function(
	x,
	formula,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("fixed_moving_average_convergence_divergence")
}

#' @export
#' @usage NULL
#' @rdname fixed_moving_average_convergence_divergence
#'
#' @aliases fixed_moving_average_convergence_divergence
MACDFIX <- fixed_moving_average_convergence_divergence

#' @export
#' @usage NULL
#' @rdname fixed_moving_average_convergence_divergence
#'
#' @aliases fixed_moving_average_convergence_divergence
fixedMovingAverageConvergenceDivergence <- fixed_moving_average_convergence_divergence

#' @usage NULL
#' @aliases fixed_moving_average_convergence_divergence
#'
#' @export
fixed_moving_average_convergence_divergence.default <- function(
	x,
	formula,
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
		C_impl_ta_MACDFIX,
		constructed_series[[1]],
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
#' @aliases fixed_moving_average_convergence_divergence
#'
#' @export
fixed_moving_average_convergence_divergence.data.frame <- function(
	x,
	formula,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		fixed_moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fixed_moving_average_convergence_divergence
#'
#' @export
fixed_moving_average_convergence_divergence.matrix <- function(
	x,
	formula,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		fixed_moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fixed_moving_average_convergence_divergence
#'
#' @export
fixed_moving_average_convergence_divergence.xts <- function(
	x,
	formula,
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
		fixed_moving_average_convergence_divergence.default(
			x = x,
			formula = formula,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MACDFIX_lookback <- fixedMovingAverageConvergenceDivergence_lookback <- fixed_moving_average_convergence_divergence_lookback <- function(
	x,
	formula,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MACDFIX_lookback,
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases fixed_moving_average_convergence_divergence
#'
#' @export
fixed_moving_average_convergence_divergence.numeric <- function(
	x,
	formula,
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
		C_impl_ta_MACDFIX,
		as.double(x),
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
