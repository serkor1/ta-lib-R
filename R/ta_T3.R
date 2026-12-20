#' @export
#' @family Overlap Studies
#'
#' @title Triple Exponential Moving Average (T3)
#' @templateVar .title Triple Exponential Moving Average (T3)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun t3_exponential_moving_average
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
#' When passed without 'x', [t3_exponential_moving_average] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#' @param volumeFactor ([double]). Volume Factor. Defaults to `0.7`.
#' @template returns
t3_exponential_moving_average <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing t3_exponential_moving_average functions
	## as a Moving Average Specification
	if (missing(x)) {
		## construct Moving Average specification
		## from call
		x <- structure(
			list(
				timePeriod = if (missing(timePeriod)) {
					5L
				} else {
					as.integer(timePeriod)
				},
				volumeFactor = if (missing(volumeFactor)) {
					0.7
				} else {
					as.double(volumeFactor)
				},
				maType = 8L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("t3_exponential_moving_average")
}

#' @export
#' @usage NULL
#' @rdname t3_exponential_moving_average
#'
#' @aliases t3_exponential_moving_average
T3 <- t3_exponential_moving_average

#' @export
#' @usage NULL
#' @rdname t3_exponential_moving_average
#'
#' @aliases t3_exponential_moving_average
t3ExponentialMovingAverage <- t3_exponential_moving_average

#' @usage NULL
#' @aliases t3_exponential_moving_average
#'
#' @export
t3_exponential_moving_average.default <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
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
		C_impl_ta_T3,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(volumeFactor),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases t3_exponential_moving_average
#'
#' @export
t3_exponential_moving_average.data.frame <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		t3_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			volumeFactor = volumeFactor,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases t3_exponential_moving_average
#'
#' @export
t3_exponential_moving_average.matrix <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		t3_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			volumeFactor = volumeFactor,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases t3_exponential_moving_average
#'
#' @export
t3_exponential_moving_average.xts <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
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
		t3_exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			volumeFactor = volumeFactor,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}


#' @usage NULL
#' @aliases t3_exponential_moving_average
#'
#' @export
t3_exponential_moving_average.numeric <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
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
		C_impl_ta_T3,
		as.double(x),
		as.integer(timePeriod),
		as.double(volumeFactor),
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
T3_lookback <- t3ExponentialMovingAverage_lookback <- t3_exponential_moving_average_lookback <- function(
	x,
	cols,
	timePeriod = 5,
	volumeFactor = 0.7,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_T3_lookback,
		as.integer(timePeriod),
		as.double(volumeFactor)
	)
}
