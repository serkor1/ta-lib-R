#' @export
#' @family Pattern Recognition
#'
#' @title Concealing Baby Swallow
#' @templateVar .title Concealing Baby Swallow
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun concealing_baby_swallow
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
concealing_baby_swallow <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("concealing_baby_swallow")
}

#' @export
#' @usage NULL
#' @rdname concealing_baby_swallow
#'
#' @aliases concealing_baby_swallow
CDLCONCEALBABYSWALL <- concealing_baby_swallow

#' @export
#' @usage NULL
#' @rdname concealing_baby_swallow
#'
#' @aliases concealing_baby_swallow
concealingBabySwallow <- concealing_baby_swallow

#' @usage NULL
#' @aliases concealing_baby_swallow
#'
#' @export
concealing_baby_swallow.default <- function(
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
		C_impl_ta_CDLCONCEALBABYSWALL,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "ConcealingBabySwallow"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases concealing_baby_swallow
#'
#' @export
concealing_baby_swallow.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		concealing_baby_swallow.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases concealing_baby_swallow
#'
#' @export
concealing_baby_swallow.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		concealing_baby_swallow.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases concealing_baby_swallow
#'
#' @export
concealing_baby_swallow.xts <- function(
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
		concealing_baby_swallow.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLCONCEALBABYSWALL_lookback <- concealingBabySwallow_lookback <- concealing_baby_swallow_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLCONCEALBABYSWALL_lookback
	)
}
