#' @export
#' @family Momentum Indicators
#'
#' @title Stochastic
#' @templateVar .title Stochastic
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun stochastic
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~high + low + close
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
#' @param fastKPeriod ([integer]). Time period for building the Fast-K line. Defaults to `5`.
#' @param slowKPeriod ([integer]). Smoothing for making the Slow-K line. Usually set to 3. Defaults to `3`.
#' @param slowKMa ([integer]). Type of Moving Average for Slow-K. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @param slowDPeriod ([integer]). Smoothing for making the Slow-D line. Defaults to `3`.
#' @param slowDMa ([integer]). Type of Moving Average for Slow-D. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
stochastic <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("stochastic")
}

#' @export
#' @usage NULL
#' @rdname stochastic
#'
#' @aliases stochastic
STOCH <- stochastic

#' @usage NULL
#' @aliases stochastic
#'
#' @export
stochastic.default <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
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
		formula.default = ~ high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_STOCH,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(fastKPeriod),
		as.integer(slowKPeriod),
		as.maType(slowKMa),
		as.integer(slowDPeriod),
		as.maType(slowDMa),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases stochastic
#'
#' @export
stochastic.data.frame <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			slowKPeriod = slowKPeriod,
			slowKMa = slowKMa,
			slowDPeriod = slowDPeriod,
			slowDMa = slowDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic
#'
#' @export
stochastic.matrix <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			slowKPeriod = slowKPeriod,
			slowKMa = slowKMa,
			slowDPeriod = slowDPeriod,
			slowDMa = slowDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic
#'
#' @export
stochastic.xts <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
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
		stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			slowKPeriod = slowKPeriod,
			slowKMa = slowKMa,
			slowDPeriod = slowDPeriod,
			slowDMa = slowDMa,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
STOCH_lookback <- stochastic_lookback <- function(
	x,
	formula,
	fastKPeriod = 5,
	slowKPeriod = 3,
	slowKMa = 0,
	slowDPeriod = 3,
	slowDMa = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_STOCH_lookback,
		as.integer(fastKPeriod),
		as.integer(slowKPeriod),
		as.maType(slowKMa),
		as.integer(slowDPeriod),
		as.maType(slowDMa)
	)
}
