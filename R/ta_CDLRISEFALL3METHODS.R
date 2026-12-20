#' @export
#' @family Pattern Recognition
#'
#' @title Rising/Falling Three Methods
#' @templateVar .title Rising/Falling Three Methods
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rise_fall_3_methods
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
rise_fall_3_methods <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("rise_fall_3_methods")
}

#' @export
#' @usage NULL
#' @rdname rise_fall_3_methods
#'
#' @aliases rise_fall_3_methods
CDLRISEFALL3METHODS <- rise_fall_3_methods

#' @export
#' @usage NULL
#' @rdname rise_fall_3_methods
#'
#' @aliases rise_fall_3_methods
riseFall3Methods <- rise_fall_3_methods

#' @usage NULL
#' @aliases rise_fall_3_methods
#'
#' @export
rise_fall_3_methods.default <- function(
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
		C_impl_ta_CDLRISEFALL3METHODS,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "RiseFall3Methods"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases rise_fall_3_methods
#'
#' @export
rise_fall_3_methods.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		rise_fall_3_methods.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rise_fall_3_methods
#'
#' @export
rise_fall_3_methods.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		rise_fall_3_methods.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rise_fall_3_methods
#'
#' @export
rise_fall_3_methods.xts <- function(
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
		rise_fall_3_methods.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
CDLRISEFALL3METHODS_lookback <- riseFall3Methods_lookback <- rise_fall_3_methods_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLRISEFALL3METHODS_lookback
	)
}
