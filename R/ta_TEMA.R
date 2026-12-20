#' @export
#' @family Overlap Studies
#'
#' @title Triple Exponential Moving Average
#' @templateVar .title Triple Exponential Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun triple_exponential_moving_average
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
#' When passed without 'x', [triple_exponential_moving_average] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
triple_exponential_moving_average <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing triple_exponential_moving_average functions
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
				maType = 4L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("triple_exponential_moving_average")
}

#' @export
#' @usage NULL
#' @rdname triple_exponential_moving_average
#'
#' @aliases triple_exponential_moving_average
TEMA <- triple_exponential_moving_average

#' @export
#' @usage NULL
#' @rdname triple_exponential_moving_average
#'
#' @aliases triple_exponential_moving_average
tripleExponentialMovingAverage <- triple_exponential_moving_average

#' @usage NULL
#' @aliases triple_exponential_moving_average
#'
#' @export
triple_exponential_moving_average.default <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~close,
		formula = cols,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_TEMA,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases triple_exponential_moving_average
#'
#' @export
triple_exponential_moving_average.data.frame <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		triple_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triple_exponential_moving_average
#'
#' @export
triple_exponential_moving_average.matrix <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		triple_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triple_exponential_moving_average
#'
#' @export
triple_exponential_moving_average.xts <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}

	as.xts(
		triple_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
#' @aliases triple_exponential_moving_average
#'
#' @export
triple_exponential_moving_average.numeric <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## warn if 'cols' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(cols)) {
		warning("'cols' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## pass to 'C' directly
	## with the input vector
	x <- .Call(
		C_impl_ta_TEMA,
		as.double(x),
		as.integer(timePeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}

#' @usage NULL
TEMA_lookback <- tripleExponentialMovingAverage_lookback <- triple_exponential_moving_average_lookback <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TEMA_lookback,
		as.integer(timePeriod)
	)
}
