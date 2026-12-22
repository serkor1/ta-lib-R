#' @export
#' @family Volume Indicators
#'
#' @title Klinger Volume Oscillator
#' @templateVar .title Klinger Volume Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun klinger_volume_oscillator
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
#' @param fastPeriod ([integer]). Period of the faster smoothing of the volume force. Defaults to `34`.
#' @param slowPeriod ([integer]). Period of the slower smoothing of the volume force. Defaults to `55`.
#' @param signalPeriod ([integer]). Smoothing for the trigger line. Defaults to `13`.
#' @template returns
klinger_volume_oscillator <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("klinger_volume_oscillator")
}

#' @export
#' @usage NULL
#' @rdname klinger_volume_oscillator
#'
#' @aliases klinger_volume_oscillator
KVO <- klinger_volume_oscillator

#' @export
#' @usage NULL
#' @rdname klinger_volume_oscillator
#'
#' @aliases klinger_volume_oscillator
klingerVolumeOscillator <- klinger_volume_oscillator

#' @usage NULL
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.default <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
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
		C_impl_ta_KVO,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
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
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.data.frame <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		klinger_volume_oscillator.default(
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
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.matrix <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		klinger_volume_oscillator.default(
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
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.xts <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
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
		klinger_volume_oscillator.default(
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
KVO_lookback <- klingerVolumeOscillator_lookback <- klinger_volume_oscillator_lookback <- function(
	x,
	formula,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KVO_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}
