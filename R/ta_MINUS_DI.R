#' @export
#' @family Momentum Indicators
#'
#' @title Minus Directional Indicator
#' @templateVar .title Minus Directional Indicator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun minus_directional_indicator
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
#'
#' @template returns
minus_directional_indicator <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("minus_directional_indicator")
}

#' @export
#' @usage NULL
#' @rdname minus_directional_indicator
#'
#' @aliases minus_directional_indicator
MINUS_DI <- minus_directional_indicator

#' @export
#' @usage NULL
#' @rdname minus_directional_indicator
#'
#' @aliases minus_directional_indicator
minusDirectionalIndicator <- minus_directional_indicator

#' @usage NULL
#' @aliases minus_directional_indicator
#'
#' @export
minus_directional_indicator.default <- function(
	x,
	formula,
	timePeriod = 14,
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
		C_impl_ta_MINUS_DI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases minus_directional_indicator
#'
#' @export
minus_directional_indicator.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		minus_directional_indicator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases minus_directional_indicator
#'
#' @export
minus_directional_indicator.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		minus_directional_indicator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases minus_directional_indicator
#'
#' @export
minus_directional_indicator.xts <- function(
	x,
	formula,
	timePeriod = 14,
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
		minus_directional_indicator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MINUS_DI_lookback <- minusDirectionalIndicator_lookback <- minus_directional_indicator_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MINUS_DI_lookback,
		as.integer(timePeriod)
	)
}
