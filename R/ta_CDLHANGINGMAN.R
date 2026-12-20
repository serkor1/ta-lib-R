#' @export
#' @family Pattern Recognition
#'
#' @title Hanging Man
#' @templateVar .title Hanging Man
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun hanging_man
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
hanging_man <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("hanging_man")
}

#' @export
#' @usage NULL
#' @rdname hanging_man
#'
#' @aliases hanging_man
CDLHANGINGMAN <- hanging_man

#' @export
#' @usage NULL
#' @rdname hanging_man
#'
#' @aliases hanging_man
hangingMan <- hanging_man

#' @usage NULL
#' @aliases hanging_man
#'
#' @export
hanging_man.default <- function(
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
		C_impl_ta_CDLHANGINGMAN,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "HangingMan"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases hanging_man
#'
#' @export
hanging_man.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		hanging_man.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases hanging_man
#'
#' @export
hanging_man.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		hanging_man.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases hanging_man
#'
#' @export
hanging_man.xts <- function(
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
		hanging_man.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
CDLHANGINGMAN_lookback <- hangingMan_lookback <- hanging_man_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLHANGINGMAN_lookback
	)
}
