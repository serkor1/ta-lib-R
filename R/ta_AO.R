#' @export
#' @family Momentum Indicators
#'
#' @title Awesome Oscillator
#' @templateVar .title Awesome Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun awesome_oscillator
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
#' @template returns
awesome_oscillator <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	na.bridge = FALSE,
	...
) {
	UseMethod("awesome_oscillator")
}

#' @export
#' @usage NULL
#' @rdname awesome_oscillator
#'
#' @aliases awesome_oscillator
AO <- awesome_oscillator

#' @export
#' @usage NULL
#' @rdname awesome_oscillator
#'
#' @aliases awesome_oscillator
awesomeOscillator <- awesome_oscillator

#' @usage NULL
#' @aliases awesome_oscillator
#'
#' @export
awesome_oscillator.default <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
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
		C_impl_ta_AO,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases awesome_oscillator
#'
#' @export
awesome_oscillator.data.frame <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		awesome_oscillator.default(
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
#' @aliases awesome_oscillator
#'
#' @export
awesome_oscillator.matrix <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		awesome_oscillator.default(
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
#' @aliases awesome_oscillator
#'
#' @export
awesome_oscillator.xts <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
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
		awesome_oscillator.default(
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
AO_lookback <- awesomeOscillator_lookback <- awesome_oscillator_lookback <- function(
	x,
	formula,
	fastPeriod = 5,
	slowPeriod = 34,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_AO_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod)
	)
}
