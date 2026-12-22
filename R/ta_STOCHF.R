#' @export
#' @family Momentum Indicators
#'
#' @title Stochastic Fast
#' @templateVar .title Stochastic Fast
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun fast_stochastic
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
#' @param fastDPeriod ([integer]). Smoothing for making the Fast-D line. Usually set to 3. Defaults to `3`.
#' @param fastDMa ([integer]). Type of Moving Average for Fast-D. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
fast_stochastic <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("fast_stochastic")
}

#' @export
#' @usage NULL
#' @rdname fast_stochastic
#'
#' @aliases fast_stochastic
STOCHF <- fast_stochastic

#' @export
#' @usage NULL
#' @rdname fast_stochastic
#'
#' @aliases fast_stochastic
fastStochastic <- fast_stochastic

#' @usage NULL
#' @aliases fast_stochastic
#'
#' @export
fast_stochastic.default <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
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
		C_impl_ta_STOCHF,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(fastKPeriod),
		as.integer(fastDPeriod),
		as.maType(fastDMa),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases fast_stochastic
#'
#' @export
fast_stochastic.data.frame <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		fast_stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fast_stochastic
#'
#' @export
fast_stochastic.matrix <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		fast_stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fast_stochastic
#'
#' @export
fast_stochastic.xts <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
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
		fast_stochastic.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
STOCHF_lookback <- fastStochastic_lookback <- fast_stochastic_lookback <- function(
	x,
	formula,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_STOCHF_lookback,
		as.integer(fastKPeriod),
		as.integer(fastDPeriod),
		as.maType(fastDMa)
	)
}
