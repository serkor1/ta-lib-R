#' @export
#' @family Pattern Recognition
#'
#' @title Morning Star
#' @templateVar .title Morning Star
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun morning_star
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
morning_star <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	UseMethod("morning_star")
}

#' @export
#' @usage NULL
#' @rdname morning_star
#'
#' @aliases morning_star
CDLMORNINGSTAR <- morning_star

#' @export
#' @usage NULL
#' @rdname morning_star
#'
#' @aliases morning_star
morningStar <- morning_star

#' @usage NULL
#' @aliases morning_star
#'
#' @export
morning_star.default <- function(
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
		C_impl_ta_CDLMORNINGSTAR,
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
	names(x) <- "MorningStar"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases morning_star
#'
#' @export
morning_star.data.frame <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		morning_star.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases morning_star
#'
#' @export
morning_star.matrix <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		morning_star.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases morning_star
#'
#' @export
morning_star.xts <- function(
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
		morning_star.default(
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
CDLMORNINGSTAR_lookback <- morningStar_lookback <- morning_star_lookback <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLMORNINGSTAR_lookback,
		as.double(penetration)
	)
}
