#' @export
#' @family Volatility Indicators
#'
#' @title Normalized Average True Range
#' @templateVar .title Normalized Average True Range
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun normalized_average_true_range
#' @templateVar .family Volatility Indicators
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
normalized_average_true_range <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("normalized_average_true_range")
}

#' @export
#' @usage NULL
#' @rdname normalized_average_true_range
#'
#' @aliases normalized_average_true_range
NATR <- normalized_average_true_range

#' @export
#' @usage NULL
#' @rdname normalized_average_true_range
#'
#' @aliases normalized_average_true_range
normalizedAverageTrueRange <- normalized_average_true_range

#' @usage NULL
#' @aliases normalized_average_true_range
#'
#' @export
normalized_average_true_range.default <- function(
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
		C_impl_ta_NATR,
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
#' @aliases normalized_average_true_range
#'
#' @export
normalized_average_true_range.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		normalized_average_true_range.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases normalized_average_true_range
#'
#' @export
normalized_average_true_range.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		normalized_average_true_range.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases normalized_average_true_range
#'
#' @export
normalized_average_true_range.xts <- function(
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
		normalized_average_true_range.default(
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
NATR_lookback <- normalizedAverageTrueRange_lookback <- normalized_average_true_range_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_NATR_lookback,
		as.integer(timePeriod)
	)
}
