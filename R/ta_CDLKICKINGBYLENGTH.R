#' @export
#' @family Pattern Recognition
#'
#' @title Kicking - bull/bear determined by the longer marubozu
#' @templateVar .title Kicking - bull/bear determined by the longer marubozu
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun kicking_by_length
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
kicking_by_length <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("kicking_by_length")
}

#' @export
#' @usage NULL
#' @rdname kicking_by_length
#'
#' @aliases kicking_by_length
CDLKICKINGBYLENGTH <- kicking_by_length

#' @export
#' @usage NULL
#' @rdname kicking_by_length
#'
#' @aliases kicking_by_length
kickingByLength <- kicking_by_length

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.default <- function(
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
		C_impl_ta_CDLKICKINGBYLENGTH,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "KickingByLength"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		kicking_by_length.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		kicking_by_length.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.xts <- function(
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
		kicking_by_length.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLKICKINGBYLENGTH_lookback <- kickingByLength_lookback <- kicking_by_length_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLKICKINGBYLENGTH_lookback
	)
}
