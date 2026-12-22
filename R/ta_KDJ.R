#' @export
#' @family Momentum Indicators
#'
#' @title KDJ Stochastic
#' @templateVar .title KDJ Stochastic
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun kdj_stochastic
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
#' @param fastKPeriod ([integer]). Time period for building the Fast-K line. Defaults to `9`.
#' @param slowKPeriod ([integer]). Smoothing for making the Slow-K line. Usually set to 3. Defaults to `3`.
#' @param slowKMa ([integer]). Type of Moving Average for Slow-K. Defaults to `11` ([RMA]). Can also be passed as talib::RMA. See [maType] for the available codes.
#' @param slowDPeriod ([integer]). Smoothing for making the Slow-D line. Defaults to `3`.
#' @param slowDMa ([integer]). Type of Moving Average for Slow-D. Defaults to `11` ([RMA]). Can also be passed as talib::RMA. See [maType] for the available codes.
#' @template returns
kdj_stochastic <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
	na.bridge = FALSE,
	...
) {
	UseMethod("kdj_stochastic")
}

#' @export
#' @usage NULL
#' @rdname kdj_stochastic
#'
#' @aliases kdj_stochastic
KDJ <- kdj_stochastic

#' @export
#' @usage NULL
#' @rdname kdj_stochastic
#'
#' @aliases kdj_stochastic
kdjStochastic <- kdj_stochastic

#' @usage NULL
#' @aliases kdj_stochastic
#'
#' @export
kdj_stochastic.default <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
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
		C_impl_ta_KDJ,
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
#' @aliases kdj_stochastic
#'
#' @export
kdj_stochastic.data.frame <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		kdj_stochastic.default(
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
#' @aliases kdj_stochastic
#'
#' @export
kdj_stochastic.matrix <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		kdj_stochastic.default(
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
#' @aliases kdj_stochastic
#'
#' @export
kdj_stochastic.xts <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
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
		kdj_stochastic.default(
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
KDJ_lookback <- kdjStochastic_lookback <- kdj_stochastic_lookback <- function(
	x,
	formula,
	fastKPeriod = 9,
	slowKPeriod = 3,
	slowKMa = 11,
	slowDPeriod = 3,
	slowDMa = 11,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KDJ_lookback,
		as.integer(fastKPeriod),
		as.integer(slowKPeriod),
		as.maType(slowKMa),
		as.integer(slowDPeriod),
		as.maType(slowDMa)
	)
}
