#' @export
#' @family Pattern Recognition
#'
#' @title Rising/Falling Three Methods
#' @templateVar .title Rising/Falling Three Methods
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rise_fall_three_methods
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
rise_fall_three_methods <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("rise_fall_three_methods")
}

#' @export
#' @usage NULL
#' @rdname rise_fall_three_methods
#'
#' @aliases rise_fall_three_methods
CDLRISEFALL3METHODS <- rise_fall_three_methods

#' @export
#' @usage NULL
#' @rdname rise_fall_three_methods
#'
#' @aliases rise_fall_three_methods
riseFallThreeMethods <- rise_fall_three_methods

#' @usage NULL
#' @aliases rise_fall_three_methods
#'
#' @export
rise_fall_three_methods.default <- function(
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
		C_impl_ta_CDLRISEFALL3METHODS,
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
#' @aliases rise_fall_three_methods
#'
#' @export
rise_fall_three_methods.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		rise_fall_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rise_fall_three_methods
#'
#' @export
rise_fall_three_methods.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		rise_fall_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rise_fall_three_methods
#'
#' @export
rise_fall_three_methods.xts <- function(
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
		rise_fall_three_methods.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLRISEFALL3METHODS_lookback <- riseFallThreeMethods_lookback <- rise_fall_three_methods_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLRISEFALL3METHODS_lookback
	)
}
