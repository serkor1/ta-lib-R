#' @export
#' @family Momentum Indicators
#'
#' @title MACD with controllable MA type
#' @templateVar .title MACD with controllable MA type
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun extended_moving_average_convergence_divergence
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
#' @param fastMa ([integer]). Type of Moving Average for fast MA. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @param slowPeriod ([integer]). Period of the slow MA. Defaults to `26`.
#' @param slowMa ([integer]). Type of Moving Average for slow MA. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @param signalMa ([integer]). Type of Moving Average for signal line. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
extended_moving_average_convergence_divergence <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("extended_moving_average_convergence_divergence")
}

#' @export
#' @usage NULL
#' @rdname extended_moving_average_convergence_divergence
#'
#' @aliases extended_moving_average_convergence_divergence
MACDEXT <- extended_moving_average_convergence_divergence

#' @export
#' @usage NULL
#' @rdname extended_moving_average_convergence_divergence
#'
#' @aliases extended_moving_average_convergence_divergence
extendedMovingAverageConvergenceDivergence <- extended_moving_average_convergence_divergence

#' @usage NULL
#' @aliases extended_moving_average_convergence_divergence
#'
#' @export
extended_moving_average_convergence_divergence.default <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula = cols,
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MACDEXT,
		constructed_series[[1]],
		as.integer(fastPeriod),
		as.maType(fastMa),
		as.integer(slowPeriod),
		as.maType(slowMa),
		as.integer(signalPeriod),
		as.maType(signalMa),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases extended_moving_average_convergence_divergence
#'
#' @export
extended_moving_average_convergence_divergence.data.frame <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		extended_moving_average_convergence_divergence.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			fastMa = fastMa,
			slowPeriod = slowPeriod,
			slowMa = slowMa,
			signalPeriod = signalPeriod,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases extended_moving_average_convergence_divergence
#'
#' @export
extended_moving_average_convergence_divergence.matrix <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		extended_moving_average_convergence_divergence.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			fastMa = fastMa,
			slowPeriod = slowPeriod,
			slowMa = slowMa,
			signalPeriod = signalPeriod,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases extended_moving_average_convergence_divergence
#'
#' @export
extended_moving_average_convergence_divergence.xts <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}

	as.xts(
		extended_moving_average_convergence_divergence.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			fastMa = fastMa,
			slowPeriod = slowPeriod,
			slowMa = slowMa,
			signalPeriod = signalPeriod,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MACDEXT_lookback <- extendedMovingAverageConvergenceDivergence_lookback <- extended_moving_average_convergence_divergence_lookback <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MACDEXT_lookback,
		as.integer(fastPeriod),
		as.maType(fastMa),
		as.integer(slowPeriod),
		as.maType(slowMa),
		as.integer(signalPeriod),
		as.maType(signalMa)
	)
}

#' @usage NULL
#' @aliases extended_moving_average_convergence_divergence
#'
#' @export
extended_moving_average_convergence_divergence.numeric <- function(
	x,
	cols,
	fastPeriod = 12,
	fastMa = 0,
	slowPeriod = 26,
	slowMa = 0,
	signalPeriod = 9,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	## warn if 'cols' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(cols)) {
		warning("'cols' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_MACDEXT,
		as.double(x),
		as.integer(fastPeriod),
		as.maType(fastMa),
		as.integer(slowPeriod),
		as.maType(slowMa),
		as.integer(signalPeriod),
		as.maType(signalMa),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}
