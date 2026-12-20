#' @export
#' @family Pattern Recognition
#'
#' @title Doji Star
#' @templateVar .title Doji Star
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun doji_star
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
doji_star <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("doji_star")
}

#' @export
#' @usage NULL
#' @rdname doji_star
#'
#' @aliases doji_star
CDLDOJISTAR <- doji_star

#' @export
#' @usage NULL
#' @rdname doji_star
#'
#' @aliases doji_star
dojiStar <- doji_star

#' @usage NULL
#' @aliases doji_star
#'
#' @export
doji_star.default <- function(
	x,
	cols,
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

	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~ open + high + low + close,
		formula = cols,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CDLDOJISTAR,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "DojiStar"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases doji_star
#'
#' @export
doji_star.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		doji_star.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases doji_star
#'
#' @export
doji_star.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		doji_star.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases doji_star
#'
#' @export
doji_star.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}

	as.xts(
		doji_star.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
CDLDOJISTAR_lookback <- dojiStar_lookback <- doji_star_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLDOJISTAR_lookback
	)
}
