#' @export
#' @family Volume Indicators
#'
#' @title Price Volume Trend
#' @templateVar .title Price Volume Trend
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun price_volume_trend
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~close + volume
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
price_volume_trend <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("price_volume_trend")
}

#' @export
#' @usage NULL
#' @rdname price_volume_trend
#'
#' @aliases price_volume_trend
PVT <- price_volume_trend

#' @export
#' @usage NULL
#' @rdname price_volume_trend
#'
#' @aliases price_volume_trend
priceVolumeTrend <- price_volume_trend

#' @usage NULL
#' @aliases price_volume_trend
#'
#' @export
price_volume_trend.default <- function(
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
		formula.default = ~ close + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_PVT,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases price_volume_trend
#'
#' @export
price_volume_trend.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		price_volume_trend.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases price_volume_trend
#'
#' @export
price_volume_trend.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		price_volume_trend.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases price_volume_trend
#'
#' @export
price_volume_trend.xts <- function(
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
		price_volume_trend.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
PVT_lookback <- priceVolumeTrend_lookback <- price_volume_trend_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PVT_lookback
	)
}
