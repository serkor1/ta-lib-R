#' @export
#' @family Price Transform
#'
#' @title Median Price
#' @templateVar .title Median Price
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun median_price
#' @templateVar .family Price Transform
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
#'
#' @template returns
median_price <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("median_price")
}

#' @export
#' @usage NULL
#' @rdname median_price
#'
#' @aliases median_price
MEDPRICE <- median_price

#' @export
#' @usage NULL
#' @rdname median_price
#'
#' @aliases median_price
medianPrice <- median_price

#' @usage NULL
#' @aliases median_price
#'
#' @export
median_price.default <- function(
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
		formula.default = ~ high + low,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MEDPRICE,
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
#' @aliases median_price
#'
#' @export
median_price.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		median_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases median_price
#'
#' @export
median_price.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		median_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases median_price
#'
#' @export
median_price.xts <- function(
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
		median_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MEDPRICE_lookback <- medianPrice_lookback <- median_price_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MEDPRICE_lookback
	)
}
