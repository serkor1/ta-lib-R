#' @export
#' @family Momentum Indicators
#'
#' @title Stochastic Momentum Index
#' @templateVar .title Stochastic Momentum Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun stochastic_momentum_index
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
#' @param fastPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `2`.
#' @param slowPeriod ([integer]). Period of the first smoothing, applied to the raw momentum. Defaults to `25`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @template returns
stochastic_momentum_index <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("stochastic_momentum_index")
}

#' @export
#' @usage NULL
#' @rdname stochastic_momentum_index
#'
#' @aliases stochastic_momentum_index
SMI <- stochastic_momentum_index

#' @export
#' @usage NULL
#' @rdname stochastic_momentum_index
#'
#' @aliases stochastic_momentum_index
stochasticMomentumIndex <- stochastic_momentum_index

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.default <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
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
		formula.default = ~ high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_SMI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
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
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.data.frame <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		stochastic_momentum_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.matrix <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		stochastic_momentum_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.xts <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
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
		stochastic_momentum_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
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
SMI_lookback <- stochasticMomentumIndex_lookback <- stochastic_momentum_index_lookback <- function(
	x,
	formula,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SMI_lookback,
		as.integer(timePeriod),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}
