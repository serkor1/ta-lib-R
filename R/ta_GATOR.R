#' @export
#' @family Momentum Indicators
#'
#' @title Gator Oscillator
#' @templateVar .title Gator Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun gator_oscillator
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
#' @param jawPeriod ([integer]). Time period for the jaw line. Defaults to `13`.
#' @param jawShift ([integer]). Bars ahead the jaw line is drawn. Defaults to `8`.
#' @param teethPeriod ([integer]). Time period for the teeth line. Defaults to `8`.
#' @param teethShift ([integer]). Bars ahead the teeth line is drawn. Defaults to `5`.
#' @param lipsPeriod ([integer]). Time period for the lips line. Defaults to `5`.
#' @param lipsShift ([integer]). Bars ahead the lips line is drawn. Defaults to `3`.
#' @template returns
gator_oscillator <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
	na.bridge = FALSE,
	...
) {
	UseMethod("gator_oscillator")
}

#' @export
#' @usage NULL
#' @rdname gator_oscillator
#'
#' @aliases gator_oscillator
GATOR <- gator_oscillator

#' @export
#' @usage NULL
#' @rdname gator_oscillator
#'
#' @aliases gator_oscillator
gatorOscillator <- gator_oscillator

#' @usage NULL
#' @aliases gator_oscillator
#'
#' @export
gator_oscillator.default <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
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
		C_impl_ta_GATOR,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(jawPeriod),
		as.integer(jawShift),
		as.integer(teethPeriod),
		as.integer(teethShift),
		as.integer(lipsPeriod),
		as.integer(lipsShift),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases gator_oscillator
#'
#' @export
gator_oscillator.data.frame <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		gator_oscillator.default(
			x = x,
			formula = formula,
			jawPeriod = jawPeriod,
			jawShift = jawShift,
			teethPeriod = teethPeriod,
			teethShift = teethShift,
			lipsPeriod = lipsPeriod,
			lipsShift = lipsShift,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases gator_oscillator
#'
#' @export
gator_oscillator.matrix <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		gator_oscillator.default(
			x = x,
			formula = formula,
			jawPeriod = jawPeriod,
			jawShift = jawShift,
			teethPeriod = teethPeriod,
			teethShift = teethShift,
			lipsPeriod = lipsPeriod,
			lipsShift = lipsShift,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases gator_oscillator
#'
#' @export
gator_oscillator.xts <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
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
		gator_oscillator.default(
			x = x,
			formula = formula,
			jawPeriod = jawPeriod,
			jawShift = jawShift,
			teethPeriod = teethPeriod,
			teethShift = teethShift,
			lipsPeriod = lipsPeriod,
			lipsShift = lipsShift,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
GATOR_lookback <- gatorOscillator_lookback <- gator_oscillator_lookback <- function(
	x,
	formula,
	jawPeriod = 13,
	jawShift = 8,
	teethPeriod = 8,
	teethShift = 5,
	lipsPeriod = 5,
	lipsShift = 3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_GATOR_lookback,
		as.integer(jawPeriod),
		as.integer(jawShift),
		as.integer(teethPeriod),
		as.integer(teethShift),
		as.integer(lipsPeriod),
		as.integer(lipsShift)
	)
}
