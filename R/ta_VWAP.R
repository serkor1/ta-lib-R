#' @export
#' @family Volume Indicators
#'
#' @title Volume Weighted Average Price
#' @templateVar .title Volume Weighted Average Price
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun volume_weighted_average_price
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
#'
#' @template returns
volume_weighted_average_price <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("volume_weighted_average_price")
}

#' @export
#' @usage NULL
#' @rdname volume_weighted_average_price
#'
#' @aliases volume_weighted_average_price
VWAP <- volume_weighted_average_price

#' @export
#' @usage NULL
#' @rdname volume_weighted_average_price
#'
#' @aliases volume_weighted_average_price
volumeWeightedAveragePrice <- volume_weighted_average_price

#' @usage NULL
#' @aliases volume_weighted_average_price
#'
#' @export
volume_weighted_average_price.default <- function(
	x,
	formula,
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
		C_impl_ta_VWAP,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases volume_weighted_average_price
#'
#' @export
volume_weighted_average_price.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		volume_weighted_average_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases volume_weighted_average_price
#'
#' @export
volume_weighted_average_price.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		volume_weighted_average_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases volume_weighted_average_price
#'
#' @export
volume_weighted_average_price.xts <- function(
	x,
	formula,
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
		volume_weighted_average_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
VWAP_lookback <- volumeWeightedAveragePrice_lookback <- volume_weighted_average_price_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_VWAP_lookback
	)
}
