#' @export
#' @family Volatility Indicators
#'
#' @title Ulcer Index, rolling high
#' @templateVar .title Ulcer Index, rolling high
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ulcer_index_rolling_high
#' @templateVar .family Volatility Indicators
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
ulcer_index_rolling_high <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("ulcer_index_rolling_high")
}

#' @export
#' @usage NULL
#' @rdname ulcer_index_rolling_high
#'
#' @aliases ulcer_index_rolling_high
ULCER_ROLL <- ulcer_index_rolling_high

#' @export
#' @usage NULL
#' @rdname ulcer_index_rolling_high
#'
#' @aliases ulcer_index_rolling_high
ulcerIndexRollingHigh <- ulcer_index_rolling_high

#' @usage NULL
#' @aliases ulcer_index_rolling_high
#'
#' @export
ulcer_index_rolling_high.default <- function(
	x,
	formula,
	timePeriod = 14,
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
		formula.default = ~close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_ULCER_ROLL,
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
#' @aliases ulcer_index_rolling_high
#'
#' @export
ulcer_index_rolling_high.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ulcer_index_rolling_high.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ulcer_index_rolling_high
#'
#' @export
ulcer_index_rolling_high.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ulcer_index_rolling_high.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ulcer_index_rolling_high
#'
#' @export
ulcer_index_rolling_high.xts <- function(
	x,
	formula,
	timePeriod = 14,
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
		ulcer_index_rolling_high.default(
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
ULCER_ROLL_lookback <- ulcerIndexRollingHigh_lookback <- ulcer_index_rolling_high_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ULCER_ROLL_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases ulcer_index_rolling_high
#'
#' @export
ulcer_index_rolling_high.numeric <- function(
	x,
	formula,
	timePeriod = 14,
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
		C_impl_ta_ULCER_ROLL,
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
