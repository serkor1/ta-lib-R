#' @export
#' @family Overlap Studies
#'
#' @title SuperTrend
#' @templateVar .title SuperTrend
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun supertrend
#' @templateVar .family Overlap Studies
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
#' @param multiplier ([double]). ATR multiplier for band width. Defaults to `3`.
#' @template returns
supertrend <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	UseMethod("supertrend")
}

#' @export
#' @usage NULL
#' @rdname supertrend
#'
#' @aliases supertrend
SUPERTREND <- supertrend

#' @usage NULL
#' @aliases supertrend
#'
#' @export
supertrend.default <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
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
		C_impl_ta_SUPERTREND,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases supertrend
#'
#' @export
supertrend.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		supertrend.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases supertrend
#'
#' @export
supertrend.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		supertrend.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases supertrend
#'
#' @export
supertrend.xts <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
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
		supertrend.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SUPERTREND_lookback <- supertrend_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SUPERTREND_lookback,
		as.integer(timePeriod),
		as.double(multiplier)
	)
}
