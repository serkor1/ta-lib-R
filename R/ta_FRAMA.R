#' @export
#' @family Overlap Studies
#'
#' @title Fractal Adaptive Moving Average
#' @templateVar .title Fractal Adaptive Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun fractal_adaptive_moving_average
#' @templateVar .family Overlap Studies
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
#'
#' @template returns
fractal_adaptive_moving_average <- function(
	x,
	formula,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	UseMethod("fractal_adaptive_moving_average")
}

#' @export
#' @usage NULL
#' @rdname fractal_adaptive_moving_average
#'
#' @aliases fractal_adaptive_moving_average
FRAMA <- fractal_adaptive_moving_average

#' @export
#' @usage NULL
#' @rdname fractal_adaptive_moving_average
#'
#' @aliases fractal_adaptive_moving_average
fractalAdaptiveMovingAverage <- fractal_adaptive_moving_average

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.default <- function(
	x,
	formula,
	timePeriod = 16,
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
		C_impl_ta_FRAMA,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.data.frame <- function(
	x,
	formula,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		fractal_adaptive_moving_average.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.matrix <- function(
	x,
	formula,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		fractal_adaptive_moving_average.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.xts <- function(
	x,
	formula,
	timePeriod = 16,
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
		fractal_adaptive_moving_average.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
FRAMA_lookback <- fractalAdaptiveMovingAverage_lookback <- fractal_adaptive_moving_average_lookback <- function(
	x,
	formula,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FRAMA_lookback,
		as.integer(timePeriod)
	)
}
