#' @export
#' @family Volume Indicators
#'
#' @title Percentage Volume Oscillator
#' @templateVar .title Percentage Volume Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun percentage_volume_oscillator
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~volume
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
#' @param maType ([integer]). Type of Moving Average. Defaults to `1` ([EMA]). Can also be passed as talib::EMA. See [maType] for the available codes.
#' @template returns
percentage_volume_oscillator <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
	na.bridge = FALSE,
	...
) {
	UseMethod("percentage_volume_oscillator")
}

#' @export
#' @usage NULL
#' @rdname percentage_volume_oscillator
#'
#' @aliases percentage_volume_oscillator
PVO <- percentage_volume_oscillator

#' @export
#' @usage NULL
#' @rdname percentage_volume_oscillator
#'
#' @aliases percentage_volume_oscillator
percentageVolumeOscillator <- percentage_volume_oscillator

#' @usage NULL
#' @aliases percentage_volume_oscillator
#'
#' @export
percentage_volume_oscillator.default <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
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
		formula.default = ~volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_PVO,
		constructed_series[[1]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.maType(maType),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases percentage_volume_oscillator
#'
#' @export
percentage_volume_oscillator.data.frame <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		percentage_volume_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases percentage_volume_oscillator
#'
#' @export
percentage_volume_oscillator.matrix <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		percentage_volume_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases percentage_volume_oscillator
#'
#' @export
percentage_volume_oscillator.xts <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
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
		percentage_volume_oscillator.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
PVO_lookback <- percentageVolumeOscillator_lookback <- percentage_volume_oscillator_lookback <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PVO_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases percentage_volume_oscillator
#'
#' @export
percentage_volume_oscillator.numeric <- function(
	x,
	formula,
	fastPeriod = 12,
	slowPeriod = 26,
	maType = 1,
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
		C_impl_ta_PVO,
		as.double(x),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.maType(maType),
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
