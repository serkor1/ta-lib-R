#' @export
#' @family Momentum Indicators
#'
#' @title Premier Stochastic Oscillator
#' @templateVar .title Premier Stochastic Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun premier_stochastic_oscillator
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
#' @param fastKPeriod ([integer]). Time period for building the Fast-K line. Defaults to `8`.
#' @param emaPeriod ([integer]). Period of each of the two smoothing passes. Defaults to `5`.
#' @template returns
premier_stochastic_oscillator <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	UseMethod("premier_stochastic_oscillator")
}

#' @export
#' @usage NULL
#' @rdname premier_stochastic_oscillator
#'
#' @aliases premier_stochastic_oscillator
PSO <- premier_stochastic_oscillator

#' @export
#' @usage NULL
#' @rdname premier_stochastic_oscillator
#'
#' @aliases premier_stochastic_oscillator
premierStochasticOscillator <- premier_stochastic_oscillator

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.default <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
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
		C_impl_ta_PSO,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(fastKPeriod),
		as.integer(emaPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.data.frame <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		premier_stochastic_oscillator.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.matrix <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		premier_stochastic_oscillator.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.xts <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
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
		premier_stochastic_oscillator.default(
			x = x,
			formula = formula,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
PSO_lookback <- premierStochasticOscillator_lookback <- premier_stochastic_oscillator_lookback <- function(
	x,
	formula,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PSO_lookback,
		as.integer(fastKPeriod),
		as.integer(emaPeriod)
	)
}
