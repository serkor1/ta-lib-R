#' @export
#' @family Momentum Indicators
#'
#' @title Williams Fractal
#' @templateVar .title Williams Fractal
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun williams_fractal
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~high + low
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
#' @param leftBars ([integer]). Number of bars required to be lower/higher before the pivot. Defaults to `2`.
#' @param rightBars ([integer]). Number of bars required to be lower/higher after the pivot. Defaults to `2`.
#' @template returns
williams_fractal <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	UseMethod("williams_fractal")
}

#' @export
#' @usage NULL
#' @rdname williams_fractal
#'
#' @aliases williams_fractal
FRACTAL <- williams_fractal

#' @export
#' @usage NULL
#' @rdname williams_fractal
#'
#' @aliases williams_fractal
williamsFractal <- williams_fractal

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.default <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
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
		formula.default = ~ high + low,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_FRACTAL,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(leftBars),
		as.integer(rightBars),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.data.frame <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		williams_fractal.default(
			x = x,
			formula = formula,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.matrix <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		williams_fractal.default(
			x = x,
			formula = formula,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.xts <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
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
		williams_fractal.default(
			x = x,
			formula = formula,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
FRACTAL_lookback <- williamsFractal_lookback <- williams_fractal_lookback <- function(
	x,
	formula,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FRACTAL_lookback,
		as.integer(leftBars),
		as.integer(rightBars)
	)
}
