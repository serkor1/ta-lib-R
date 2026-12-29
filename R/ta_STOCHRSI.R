#' @export
#' @family Momentum Indicators
#'
#' @title Stochastic Relative Strength Index
#' @templateVar .title Stochastic Relative Strength Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun stochastic_relative_strength_index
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
#' @param fastKPeriod ([integer]). Time period for building the Fast-K line. Defaults to `5`.
#' @param fastDPeriod ([integer]). Smoothing for making the Fast-D line. Usually set to 3. Defaults to `3`.
#' @param fastDMa ([integer]). Type of Moving Average for Fast-D. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
stochastic_relative_strength_index <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("stochastic_relative_strength_index")
}

#' @export
#' @usage NULL
#' @rdname stochastic_relative_strength_index
#'
#' @aliases stochastic_relative_strength_index
STOCHRSI <- stochastic_relative_strength_index

#' @export
#' @usage NULL
#' @rdname stochastic_relative_strength_index
#'
#' @aliases stochastic_relative_strength_index
stochasticRelativeStrengthIndex <- stochastic_relative_strength_index

#' @usage NULL
#' @aliases stochastic_relative_strength_index
#'
#' @export
stochastic_relative_strength_index.default <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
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
		C_impl_ta_STOCHRSI,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(fastKPeriod),
		as.integer(fastDPeriod),
		as.maType(fastDMa),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases stochastic_relative_strength_index
#'
#' @export
stochastic_relative_strength_index.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		stochastic_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_relative_strength_index
#'
#' @export
stochastic_relative_strength_index.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		stochastic_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_relative_strength_index
#'
#' @export
stochastic_relative_strength_index.xts <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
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
		stochastic_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			fastKPeriod = fastKPeriod,
			fastDPeriod = fastDPeriod,
			fastDMa = fastDMa,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
STOCHRSI_lookback <- stochasticRelativeStrengthIndex_lookback <- stochastic_relative_strength_index_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_STOCHRSI_lookback,
		as.integer(timePeriod),
		as.integer(fastKPeriod),
		as.integer(fastDPeriod),
		as.maType(fastDMa)
	)
}

#' @usage NULL
#' @aliases stochastic_relative_strength_index
#'
#' @export
stochastic_relative_strength_index.numeric <- function(
	x,
	formula,
	timePeriod = 14,
	fastKPeriod = 5,
	fastDPeriod = 3,
	fastDMa = 0,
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
		C_impl_ta_STOCHRSI,
		as.double(x),
		as.integer(timePeriod),
		as.integer(fastKPeriod),
		as.integer(fastDPeriod),
		as.maType(fastDMa),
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
