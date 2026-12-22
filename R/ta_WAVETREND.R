#' @export
#' @family Momentum Indicators
#'
#' @title WaveTrend Oscillator
#' @templateVar .title WaveTrend Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun wavetrend_oscillator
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
#' @param channelPeriod ([integer]). Period of the price channel, used by both the average and the deviation. Defaults to `10`.
#' @param averagePeriod ([integer]). Smoothing for the oscillator line. Defaults to `21`.
#' @param signalPeriod ([integer]). Simple average of the oscillator line, making the signal line. Defaults to `4`.
#' @template returns
wavetrend_oscillator <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	UseMethod("wavetrend_oscillator")
}

#' @export
#' @usage NULL
#' @rdname wavetrend_oscillator
#'
#' @aliases wavetrend_oscillator
WAVETREND <- wavetrend_oscillator

#' @export
#' @usage NULL
#' @rdname wavetrend_oscillator
#'
#' @aliases wavetrend_oscillator
wavetrendOscillator <- wavetrend_oscillator

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.default <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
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
		C_impl_ta_WAVETREND,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(channelPeriod),
		as.integer(averagePeriod),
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
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.data.frame <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		wavetrend_oscillator.default(
			x = x,
			formula = formula,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.matrix <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		wavetrend_oscillator.default(
			x = x,
			formula = formula,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.xts <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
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
		wavetrend_oscillator.default(
			x = x,
			formula = formula,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
WAVETREND_lookback <- wavetrendOscillator_lookback <- wavetrend_oscillator_lookback <- function(
	x,
	formula,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_WAVETREND_lookback,
		as.integer(channelPeriod),
		as.integer(averagePeriod),
		as.integer(signalPeriod)
	)
}
