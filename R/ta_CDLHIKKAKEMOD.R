#' @export
#' @family Pattern Recognition
#'
#' @title Modified Hikkake Pattern
#' @templateVar .title Modified Hikkake Pattern
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun hikkake_mod
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @description
#' \[DESCRIPTION OF THE INDICATOR\]
#'
#' @section Formula:
#' \[DESCRIPTION OF THE FORMULA\]
#'
#' * `2` / `-2` (`200` / `-200` if `FALSE`) = the bar confirms the most recent earlier bullish / bearish pattern.
#'
#' @template description
#' @template candlestick
hikkake_mod <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("hikkake_mod")
}

#' @export
#' @usage NULL
#' @rdname hikkake_mod
#'
#' @aliases hikkake_mod
CDLHIKKAKEMOD <- hikkake_mod

#' @export
#' @usage NULL
#' @rdname hikkake_mod
#'
#' @aliases hikkake_mod
hikkakeMod <- hikkake_mod

#' @usage NULL
#' @aliases hikkake_mod
#'
#' @export
hikkake_mod.default <- function(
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
		C_impl_ta_CDLHIKKAKEMOD,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "HikkakeMod"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases hikkake_mod
#'
#' @export
hikkake_mod.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		hikkake_mod.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases hikkake_mod
#'
#' @export
hikkake_mod.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		hikkake_mod.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases hikkake_mod
#'
#' @export
hikkake_mod.xts <- function(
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
		hikkake_mod.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLHIKKAKEMOD_lookback <- hikkakeMod_lookback <- hikkake_mod_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLHIKKAKEMOD_lookback
	)
}
