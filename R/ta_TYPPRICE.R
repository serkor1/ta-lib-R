#' @export
#' @family Price Transform
#'
#' @title Typical Price
#' @templateVar .title Typical Price
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun typical_price
#' @templateVar .family Price Transform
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
typical_price <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("typical_price")
}

#' @export
#' @usage NULL
#' @rdname typical_price
#'
#' @aliases typical_price
TYPPRICE <- typical_price

#' @export
#' @usage NULL
#' @rdname typical_price
#'
#' @aliases typical_price
typicalPrice <- typical_price

#' @usage NULL
#' @aliases typical_price
#'
#' @export
typical_price.default <- function(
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
		formula.default = ~ high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_TYPPRICE,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases typical_price
#'
#' @export
typical_price.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		typical_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases typical_price
#'
#' @export
typical_price.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		typical_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases typical_price
#'
#' @export
typical_price.xts <- function(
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
		typical_price.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
TYPPRICE_lookback <- typicalPrice_lookback <- typical_price_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TYPPRICE_lookback
	)
}
