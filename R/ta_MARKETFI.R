#' @export
#' @family Volume Indicators
#'
#' @title Market Facilitation Index
#' @templateVar .title Market Facilitation Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun market_facilitation_index
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + volume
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
market_facilitation_index <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("market_facilitation_index")
}

#' @export
#' @usage NULL
#' @rdname market_facilitation_index
#'
#' @aliases market_facilitation_index
MARKETFI <- market_facilitation_index

#' @export
#' @usage NULL
#' @rdname market_facilitation_index
#'
#' @aliases market_facilitation_index
marketFacilitationIndex <- market_facilitation_index

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.default <- function(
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
		formula.default = ~ high + low + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MARKETFI,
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
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		market_facilitation_index.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		market_facilitation_index.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.xts <- function(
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
		market_facilitation_index.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MARKETFI_lookback <- marketFacilitationIndex_lookback <- market_facilitation_index_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MARKETFI_lookback
	)
}
