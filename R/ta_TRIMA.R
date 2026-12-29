#' @export
#' @family Overlap Studies
#'
#' @title Triangular Moving Average
#' @templateVar .title Triangular Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun triangular_moving_average
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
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
#' @details
#' When passed without 'x', [triangular_moving_average] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
triangular_moving_average <- function(
	x,
	formula,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing triangular_moving_average functions
	## as a Moving Average Specification
	if (missing(x)) {
		## construct Moving Average specification
		## from call
		x <- structure(
			list(
				timePeriod = if (missing(timePeriod)) {
					30L
				} else {
					as.integer(timePeriod)
				},
				maType = 5L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("triangular_moving_average")
}

#' @export
#' @usage NULL
#' @rdname triangular_moving_average
#'
#' @aliases triangular_moving_average
TRIMA <- triangular_moving_average

#' @export
#' @usage NULL
#' @rdname triangular_moving_average
#'
#' @aliases triangular_moving_average
triangularMovingAverage <- triangular_moving_average

#' @usage NULL
#' @aliases triangular_moving_average
#'
#' @export
triangular_moving_average.default <- function(
	x,
	formula,
	timePeriod = 30,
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
		formula.default = ~close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_TRIMA,
		constructed_series[[1]],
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
#' @aliases triangular_moving_average
#'
#' @export
triangular_moving_average.data.frame <- function(
	x,
	formula,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		triangular_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triangular_moving_average
#'
#' @export
triangular_moving_average.matrix <- function(
	x,
	formula,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		triangular_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triangular_moving_average
#'
#' @export
triangular_moving_average.xts <- function(
	x,
	formula,
	timePeriod = 30,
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
		triangular_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
#' @aliases triangular_moving_average
#'
#' @export
triangular_moving_average.numeric <- function(
	x,
	formula,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## warn if 'formula' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(formula)) {
		warning("'formula' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## calculate the indicator
	## with bare call to avoid
	## additional copies on univariate
	## output (was as.matrix before)
	x <- .Call(
		C_impl_ta_TRIMA,
		as.double(x),
		as.integer(timePeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (length(x) == 1L) {
		lookback <- attr(x, "lookback")
		x <- x[[1L]]
		attr(x, "lookback") <- lookback
		return(x)
	}

	x
}

#' @usage NULL
TRIMA_lookback <- triangularMovingAverage_lookback <- triangular_moving_average_lookback <- function(
	x,
	formula,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TRIMA_lookback,
		as.integer(timePeriod)
	)
}
