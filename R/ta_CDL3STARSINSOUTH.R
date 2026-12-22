#' @export
#' @family Pattern Recognition
#'
#' @title Three Stars In The South
#' @templateVar .title Three Stars In The South
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun three_stars_in_the_south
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
three_stars_in_the_south <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("three_stars_in_the_south")
}

#' @export
#' @usage NULL
#' @rdname three_stars_in_the_south
#'
#' @aliases three_stars_in_the_south
CDL3STARSINSOUTH <- three_stars_in_the_south

#' @export
#' @usage NULL
#' @rdname three_stars_in_the_south
#'
#' @aliases three_stars_in_the_south
threeStarsInTheSouth <- three_stars_in_the_south

#' @usage NULL
#' @aliases three_stars_in_the_south
#'
#' @export
three_stars_in_the_south.default <- function(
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
		C_impl_ta_CDL3STARSINSOUTH,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "ThreeStarsInTheSouth"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases three_stars_in_the_south
#'
#' @export
three_stars_in_the_south.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		three_stars_in_the_south.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases three_stars_in_the_south
#'
#' @export
three_stars_in_the_south.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		three_stars_in_the_south.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases three_stars_in_the_south
#'
#' @export
three_stars_in_the_south.xts <- function(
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
		three_stars_in_the_south.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDL3STARSINSOUTH_lookback <- threeStarsInTheSouth_lookback <- three_stars_in_the_south_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDL3STARSINSOUTH_lookback
	)
}
