#' @export
#' @family Overlap Studies
#'
#' @title Central Pivot Range
#' @templateVar .title Central Pivot Range
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun central_pivot_range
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
#'
#' @template returns
central_pivot_range <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("central_pivot_range")
}

#' @export
#' @usage NULL
#' @rdname central_pivot_range
#'
#' @aliases central_pivot_range
CPR <- central_pivot_range

#' @export
#' @usage NULL
#' @rdname central_pivot_range
#'
#' @aliases central_pivot_range
centralPivotRange <- central_pivot_range

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.default <- function(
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
		C_impl_ta_CPR,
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
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		central_pivot_range.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		central_pivot_range.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.xts <- function(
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
		central_pivot_range.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CPR_lookback <- centralPivotRange_lookback <- central_pivot_range_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CPR_lookback
	)
}
