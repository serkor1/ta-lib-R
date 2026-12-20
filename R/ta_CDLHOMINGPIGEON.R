#' @export
#' @family Pattern Recognition
#'
#' @title Homing Pigeon
#' @templateVar .title Homing Pigeon
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun homing_pigeon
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
homing_pigeon <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("homing_pigeon")
}

#' @export
#' @usage NULL
#' @rdname homing_pigeon
#'
#' @aliases homing_pigeon
CDLHOMINGPIGEON <- homing_pigeon

#' @export
#' @usage NULL
#' @rdname homing_pigeon
#'
#' @aliases homing_pigeon
homingPigeon <- homing_pigeon

#' @usage NULL
#' @aliases homing_pigeon
#'
#' @export
homing_pigeon.default <- function(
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
		C_impl_ta_CDLHOMINGPIGEON,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "HomingPigeon"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases homing_pigeon
#'
#' @export
homing_pigeon.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		homing_pigeon.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases homing_pigeon
#'
#' @export
homing_pigeon.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		homing_pigeon.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases homing_pigeon
#'
#' @export
homing_pigeon.xts <- function(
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
		homing_pigeon.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
CDLHOMINGPIGEON_lookback <- homingPigeon_lookback <- homing_pigeon_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLHOMINGPIGEON_lookback
	)
}
