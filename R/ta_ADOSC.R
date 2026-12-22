#' @export
#' @family Volume Indicators
#'
#' @title Chaikin A/D Oscillator
#' @templateVar .title Chaikin A/D Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chaikin_accumulation_distribution_oscillator
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + close + volume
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
#' @param fastPeriod ([integer]). Period of the fast MA. Defaults to `3`.
#' @param slowPeriod ([integer]). Period of the slow MA. Defaults to `10`.
#' @template returns
chaikin_accumulation_distribution_oscillator <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("chaikin_accumulation_distribution_oscillator")
}

#' @export
#' @usage NULL
#' @rdname chaikin_accumulation_distribution_oscillator
#'
#' @aliases chaikin_accumulation_distribution_oscillator
ADOSC <- chaikin_accumulation_distribution_oscillator

#' @export
#' @usage NULL
#' @rdname chaikin_accumulation_distribution_oscillator
#'
#' @aliases chaikin_accumulation_distribution_oscillator
chaikinAccumulationDistributionOscillator <- chaikin_accumulation_distribution_oscillator

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_oscillator
#'
#' @export
chaikin_accumulation_distribution_oscillator.default <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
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
		formula.default = ~ high + low + close + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_ADOSC,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_oscillator
#'
#' @export
chaikin_accumulation_distribution_oscillator.data.frame <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikin_accumulation_distribution_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_oscillator
#'
#' @export
chaikin_accumulation_distribution_oscillator.matrix <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikin_accumulation_distribution_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_oscillator
#'
#' @export
chaikin_accumulation_distribution_oscillator.xts <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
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
		chaikin_accumulation_distribution_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ADOSC_lookback <- chaikinAccumulationDistributionOscillator_lookback <- chaikin_accumulation_distribution_oscillator_lookback <- function(
	x,
	formula,
	fastPeriod = 3,
	slowPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ADOSC_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod)
	)
}
