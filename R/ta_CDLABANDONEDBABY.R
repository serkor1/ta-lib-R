#' @export
#' @family Pattern Recognition
#'
#' @title Abandoned Baby
#' @templateVar .title Abandoned Baby
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun abandoned_baby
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
abandoned_baby <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	UseMethod("abandoned_baby")
}

#' @export
#' @usage NULL
#' @rdname abandoned_baby
#'
#' @aliases abandoned_baby
CDLABANDONEDBABY <- abandoned_baby

#' @export
#' @usage NULL
#' @rdname abandoned_baby
#'
#' @aliases abandoned_baby
abandonedBaby <- abandoned_baby

#' @usage NULL
#' @aliases abandoned_baby
#'
#' @export
abandoned_baby.default <- function(
	x,
	formula,
	penetration = 0.3,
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
		C_impl_ta_CDLABANDONEDBABY,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.double(penetration),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "AbandonedBaby"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases abandoned_baby
#'
#' @export
abandoned_baby.data.frame <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		abandoned_baby.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases abandoned_baby
#'
#' @export
abandoned_baby.matrix <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		abandoned_baby.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases abandoned_baby
#'
#' @export
abandoned_baby.xts <- function(
	x,
	formula,
	penetration = 0.3,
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
		abandoned_baby.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLABANDONEDBABY_lookback <- abandonedBaby_lookback <- abandoned_baby_lookback <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLABANDONEDBABY_lookback,
		as.double(penetration)
	)
}
