#' @export
#' @family Price Transform
#'
#' @title Heikin-Ashi Candles
#' @templateVar .title Heikin-Ashi Candles
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun heikin_ashi_candles
#' @templateVar .family Price Transform
#' @templateVar .formula ~open + high + low + close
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
heikin_ashi_candles <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("heikin_ashi_candles")
}

#' @export
#' @usage NULL
#' @rdname heikin_ashi_candles
#'
#' @aliases heikin_ashi_candles
HA <- heikin_ashi_candles

#' @export
#' @usage NULL
#' @rdname heikin_ashi_candles
#'
#' @aliases heikin_ashi_candles
heikinAshiCandles <- heikin_ashi_candles

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.default <- function(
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
		formula.default = ~ open + high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_HA,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		heikin_ashi_candles.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		heikin_ashi_candles.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.xts <- function(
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
		heikin_ashi_candles.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HA_lookback <- heikinAshiCandles_lookback <- heikin_ashi_candles_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HA_lookback
	)
}
