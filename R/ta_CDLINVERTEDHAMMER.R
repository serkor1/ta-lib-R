#' @export
#' @family Pattern Recognition
#'
#' @title Inverted Hammer
#' @templateVar .title Inverted Hammer
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun inverted_hammer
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
inverted_hammer <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("inverted_hammer")
}

#' @export
#' @usage NULL
#' @rdname inverted_hammer
#'
#' @aliases inverted_hammer
CDLINVERTEDHAMMER <- inverted_hammer

#' @export
#' @usage NULL
#' @rdname inverted_hammer
#'
#' @aliases inverted_hammer
invertedHammer <- inverted_hammer

#' @usage NULL
#' @aliases inverted_hammer
#'
#' @export
inverted_hammer.default <- function(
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
		C_impl_ta_CDLINVERTEDHAMMER,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "InvertedHammer"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases inverted_hammer
#'
#' @export
inverted_hammer.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		inverted_hammer.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases inverted_hammer
#'
#' @export
inverted_hammer.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		inverted_hammer.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases inverted_hammer
#'
#' @export
inverted_hammer.xts <- function(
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
		inverted_hammer.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLINVERTEDHAMMER_lookback <- invertedHammer_lookback <- inverted_hammer_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLINVERTEDHAMMER_lookback
	)
}
