#' @export
#' @family Momentum Indicators
#'
#' @title Ultimate Oscillator
#' @templateVar .title Ultimate Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ultimate_oscillator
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
#' @param firstPeriod ([integer]). Number of bars for 1st period. Defaults to `7`.
#' @param secondPeriod ([integer]). Number of bars for 2nd period. Defaults to `14`.
#' @param thirdPeriod ([integer]). Number of bars for 3rd period. Defaults to `28`.
#' @template returns
ultimate_oscillator <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	UseMethod("ultimate_oscillator")
}

#' @export
#' @usage NULL
#' @rdname ultimate_oscillator
#'
#' @aliases ultimate_oscillator
ULTOSC <- ultimate_oscillator

#' @export
#' @usage NULL
#' @rdname ultimate_oscillator
#'
#' @aliases ultimate_oscillator
ultimateOscillator <- ultimate_oscillator

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.default <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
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
		C_impl_ta_ULTOSC,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(firstPeriod),
		as.integer(secondPeriod),
		as.integer(thirdPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.data.frame <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ultimate_oscillator.default(
			x = x,
			formula = formula,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.matrix <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ultimate_oscillator.default(
			x = x,
			formula = formula,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.xts <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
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
		ultimate_oscillator.default(
			x = x,
			formula = formula,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ULTOSC_lookback <- ultimateOscillator_lookback <- ultimate_oscillator_lookback <- function(
	x,
	formula,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ULTOSC_lookback,
		as.integer(firstPeriod),
		as.integer(secondPeriod),
		as.integer(thirdPeriod)
	)
}
