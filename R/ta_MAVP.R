#' @export
#' @family Overlap Studies
#'
#' @title Moving average with variable period
#' @templateVar .title Moving average with variable period
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun variable_moving_average_period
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
#' @templateVar .custom_example TRUE
#' @example man/examples/MAVP-example.R
## splice:documentation:end
#'
#' @template description
#' @param periods ([numeric]). Vector of periods, one per observation of the input series.
#' @param minimumPeriod ([integer]). Value less than minimum will be changed to Minimum period. Defaults to `2`.
#' @param maximumPeriod ([integer]). Value higher than maximum will be changed to Maximum period. Defaults to `30`.
#' @param maType ([integer]). Type of Moving Average. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
variable_moving_average_period <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("variable_moving_average_period")
}

#' @export
#' @usage NULL
#' @rdname variable_moving_average_period
#'
#' @aliases variable_moving_average_period
MAVP <- variable_moving_average_period

#' @export
#' @usage NULL
#' @rdname variable_moving_average_period
#'
#' @aliases variable_moving_average_period
variableMovingAveragePeriod <- variable_moving_average_period

#' @usage NULL
#' @aliases variable_moving_average_period
#'
#' @export
variable_moving_average_period.default <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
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
		C_impl_ta_MAVP,
		constructed_series[[1]],
		as.double(periods),
		as.integer(minimumPeriod),
		as.integer(maximumPeriod),
		as.maType(maType),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases variable_moving_average_period
#'
#' @export
variable_moving_average_period.data.frame <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		variable_moving_average_period.default(
			x = x,
			formula = formula,
			periods = periods,
			minimumPeriod = minimumPeriod,
			maximumPeriod = maximumPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases variable_moving_average_period
#'
#' @export
variable_moving_average_period.matrix <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		variable_moving_average_period.default(
			x = x,
			formula = formula,
			periods = periods,
			minimumPeriod = minimumPeriod,
			maximumPeriod = maximumPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases variable_moving_average_period
#'
#' @export
variable_moving_average_period.xts <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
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
		variable_moving_average_period.default(
			x = x,
			formula = formula,
			periods = periods,
			minimumPeriod = minimumPeriod,
			maximumPeriod = maximumPeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MAVP_lookback <- variableMovingAveragePeriod_lookback <- variable_moving_average_period_lookback <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MAVP_lookback,
		as.integer(minimumPeriod),
		as.integer(maximumPeriod),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases variable_moving_average_period
#'
#' @export
variable_moving_average_period.numeric <- function(
	x,
	formula,
	periods,
	minimumPeriod = 2,
	maximumPeriod = 30,
	maType = 0,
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
		C_impl_ta_MAVP,
		as.double(x),
		as.double(periods),
		as.integer(minimumPeriod),
		as.integer(maximumPeriod),
		as.maType(maType),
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
