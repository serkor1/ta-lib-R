#' @export
#' @family Momentum Indicators
#'
#' @title Accelerator/Decelerator Oscillator
#' @templateVar .title Accelerator/Decelerator Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun accelerator_decelerator_oscillator
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~high + low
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
#' @param fastPeriod ([integer]). Period of the fast MA. Defaults to `5`.
#' @param slowPeriod ([integer]). Period of the slow MA. Defaults to `34`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `5`.
#' @template returns
accelerator_decelerator_oscillator <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	UseMethod("accelerator_decelerator_oscillator")
}

#' @export
#' @usage NULL
#' @rdname accelerator_decelerator_oscillator
#'
#' @aliases accelerator_decelerator_oscillator
AC <- accelerator_decelerator_oscillator

#' @export
#' @usage NULL
#' @rdname accelerator_decelerator_oscillator
#'
#' @aliases accelerator_decelerator_oscillator
acceleratorDeceleratorOscillator <- accelerator_decelerator_oscillator

#' @usage NULL
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.default <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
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
		formula.default = ~ high + low,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_AC,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.data.frame <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		accelerator_decelerator_oscillator.default(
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.matrix <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		accelerator_decelerator_oscillator.default(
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.xts <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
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
		accelerator_decelerator_oscillator.default(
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
AC_lookback <- acceleratorDeceleratorOscillator_lookback <- accelerator_decelerator_oscillator_lookback <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_AC_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}
