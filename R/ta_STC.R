#' @export
#' @family Momentum Indicators
#'
#' @title Schaff Trend Cycle
#' @templateVar .title Schaff Trend Cycle
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun schaff_trend_cycle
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
#' @param fastPeriod ([integer]). Period of the fast EMA. Defaults to `23`.
#' @param slowPeriod ([integer]). Period of the slow EMA. Defaults to `50`.
#' @param cyclePeriod ([integer]). Window of both stochastic stages. Defaults to `10`.
#' @template returns
schaff_trend_cycle <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("schaff_trend_cycle")
}

#' @export
#' @usage NULL
#' @rdname schaff_trend_cycle
#'
#' @aliases schaff_trend_cycle
STC <- schaff_trend_cycle

#' @export
#' @usage NULL
#' @rdname schaff_trend_cycle
#'
#' @aliases schaff_trend_cycle
schaffTrendCycle <- schaff_trend_cycle

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.default <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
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
		C_impl_ta_STC,
		constructed_series[[1]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.data.frame <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		schaff_trend_cycle.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.matrix <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		schaff_trend_cycle.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.xts <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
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
		schaff_trend_cycle.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
STC_lookback <- schaffTrendCycle_lookback <- schaff_trend_cycle_lookback <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_STC_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.numeric <- function(
	x,
	formula,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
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
		C_impl_ta_STC,
		as.double(x),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod),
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
