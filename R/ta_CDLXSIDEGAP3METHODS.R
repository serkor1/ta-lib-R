#' @export
#' @family Pattern Recognition
#'
#' @title Upside/Downside Gap Three Methods
#' @templateVar .title Upside/Downside Gap Three Methods
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun xside_gap_three_methods
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @description
#' \[DESCRIPTION OF THE INDICATOR\]
#'
#' @section Formula:
#' \[DESCRIPTION OF THE FORMULA\]
#'
#'
#' @template description
#' @template candlestick
xside_gap_three_methods <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("xside_gap_three_methods")
}

#' @export
#' @usage NULL
#' @rdname xside_gap_three_methods
#'
#' @aliases xside_gap_three_methods
CDLXSIDEGAP3METHODS <- xside_gap_three_methods

#' @export
#' @usage NULL
#' @rdname xside_gap_three_methods
#'
#' @aliases xside_gap_three_methods
xsideGapThreeMethods <- xside_gap_three_methods

#' @usage NULL
#' @aliases xside_gap_three_methods
#'
#' @export
xside_gap_three_methods.default <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	## get candlestick pattern
	## options
	##
	## NOTE: this adds an overhead
	##       of ~60% (from 50 microseconds to 80 microseconds) it needs to be set outside of the function without bloating the number of functions
	candlestick_setting()

	## get normalization option
	normalize <- as.logical(
		getOption("talib.normalize", TRUE)
	)

	## validate 'formula'-argument
	## if explicitly passed
	if (!missing(formula)) {
		assert_formula(formula)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~ open + high + low + close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CDLXSIDEGAP3METHODS,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases xside_gap_three_methods
#'
#' @export
xside_gap_three_methods.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		xside_gap_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases xside_gap_three_methods
#'
#' @export
xside_gap_three_methods.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		xside_gap_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases xside_gap_three_methods
#'
#' @export
xside_gap_three_methods.xts <- function(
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
		xside_gap_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLXSIDEGAP3METHODS_lookback <- xsideGapThreeMethods_lookback <- xside_gap_three_methods_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLXSIDEGAP3METHODS_lookback
	)
}
