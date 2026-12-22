#' @export
#' @family Pattern Recognition
#'
#' @title Evening Star
#' @templateVar .title Evening Star
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun evening_star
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
evening_star <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	UseMethod("evening_star")
}

#' @export
#' @usage NULL
#' @rdname evening_star
#'
#' @aliases evening_star
CDLEVENINGSTAR <- evening_star

#' @export
#' @usage NULL
#' @rdname evening_star
#'
#' @aliases evening_star
eveningStar <- evening_star

#' @usage NULL
#' @aliases evening_star
#'
#' @export
evening_star.default <- function(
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
		C_impl_ta_CDLEVENINGSTAR,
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
	names(x) <- "EveningStar"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases evening_star
#'
#' @export
evening_star.data.frame <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		evening_star.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases evening_star
#'
#' @export
evening_star.matrix <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		evening_star.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases evening_star
#'
#' @export
evening_star.xts <- function(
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
		evening_star.default(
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
CDLEVENINGSTAR_lookback <- eveningStar_lookback <- evening_star_lookback <- function(
	x,
	formula,
	penetration = 0.3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLEVENINGSTAR_lookback,
		as.double(penetration)
	)
}
