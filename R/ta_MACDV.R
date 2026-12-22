#' @export
#' @family Momentum Indicators
#'
#' @title MACD-V, Volatility Normalised Momentum
#' @templateVar .title MACD-V, Volatility Normalised Momentum
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun moving_average_convergence_divergence_volatility_normalised_momentum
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
#' @param fastPeriod ([integer]). Period of the fast MA. Defaults to `12`.
#' @param slowPeriod ([integer]). Period of the slow MA and of the ATR. Defaults to `26`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @template returns
moving_average_convergence_divergence_volatility_normalised_momentum <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod(
		"moving_average_convergence_divergence_volatility_normalised_momentum"
	)
}

#' @export
#' @usage NULL
#' @rdname moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
MACDV <- moving_average_convergence_divergence_volatility_normalised_momentum

#' @export
#' @usage NULL
#' @rdname moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
movingAverageConvergenceDivergenceVolatilityNormalisedMomentum <- moving_average_convergence_divergence_volatility_normalised_momentum

#' @usage NULL
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @export
moving_average_convergence_divergence_volatility_normalised_momentum.default <- function(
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
		formula.default = ~ high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MACDV,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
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
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @export
moving_average_convergence_divergence_volatility_normalised_momentum.data.frame <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		moving_average_convergence_divergence_volatility_normalised_momentum.default(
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
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @export
moving_average_convergence_divergence_volatility_normalised_momentum.matrix <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		moving_average_convergence_divergence_volatility_normalised_momentum.default(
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
#' @aliases moving_average_convergence_divergence_volatility_normalised_momentum
#'
#' @export
moving_average_convergence_divergence_volatility_normalised_momentum.xts <- function(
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
		moving_average_convergence_divergence_volatility_normalised_momentum.default(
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
MACDV_lookback <- movingAverageConvergenceDivergenceVolatilityNormalisedMomentum_lookback <- moving_average_convergence_divergence_volatility_normalised_momentum_lookback <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MACDV_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}
