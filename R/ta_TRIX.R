#' @export
#' @family Momentum Indicators
#'
#' @title 1-day Rate-Of-Change (ROC) of a Triple Smooth EMA
#' @templateVar .title 1-day Rate-Of-Change (ROC) of a Triple Smooth EMA
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun triple_exponential_average
#' @templateVar .family Momentum Indicators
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
#' @template description
#'
#' @template returns
triple_exponential_average <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	UseMethod("triple_exponential_average")
}

#' @export
#' @usage NULL
#' @rdname triple_exponential_average
#'
#' @aliases triple_exponential_average
TRIX <- triple_exponential_average

#' @export
#' @usage NULL
#' @rdname triple_exponential_average
#'
#' @aliases triple_exponential_average
tripleExponentialAverage <- triple_exponential_average

#' @usage NULL
#' @aliases triple_exponential_average
#'
#' @export
triple_exponential_average.default <- function(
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
		formula = cols,
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_TRIX,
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
#' @aliases triple_exponential_average
#'
#' @export
triple_exponential_average.data.frame <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		triple_exponential_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triple_exponential_average
#'
#' @export
triple_exponential_average.matrix <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		triple_exponential_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases triple_exponential_average
#'
#' @export
triple_exponential_average.xts <- function(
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
		triple_exponential_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
TRIX_lookback <- tripleExponentialAverage_lookback <- triple_exponential_average_lookback <- function(
	x,
	cols,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TRIX_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases triple_exponential_average
#'
#' @export
triple_exponential_average.numeric <- function(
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

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_TRIX,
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
