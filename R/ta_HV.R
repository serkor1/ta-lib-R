#' @export
#' @family Volatility Indicators
#'
#' @title Historical Volatility
#' @templateVar .title Historical Volatility
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun historical_volatility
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
#' @param annualization ([double]). Periods per year; 1 leaves the per-bar figure. Defaults to `252`.
#' @template returns
historical_volatility <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	UseMethod("historical_volatility")
}

#' @export
#' @usage NULL
#' @rdname historical_volatility
#'
#' @aliases historical_volatility
HV <- historical_volatility

#' @export
#' @usage NULL
#' @rdname historical_volatility
#'
#' @aliases historical_volatility
historicalVolatility <- historical_volatility

#' @usage NULL
#' @aliases historical_volatility
#'
#' @export
historical_volatility.default <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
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
		C_impl_ta_HV,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(annualization),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases historical_volatility
#'
#' @export
historical_volatility.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		historical_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases historical_volatility
#'
#' @export
historical_volatility.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		historical_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases historical_volatility
#'
#' @export
historical_volatility.xts <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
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
		historical_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HV_lookback <- historicalVolatility_lookback <- historical_volatility_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HV_lookback,
		as.integer(timePeriod),
		as.double(annualization)
	)
}

#' @usage NULL
#' @aliases historical_volatility
#'
#' @export
historical_volatility.numeric <- function(
	x,
	formula,
	timePeriod = 20,
	annualization = 252,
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
		C_impl_ta_HV,
		as.double(x),
		as.integer(timePeriod),
		as.double(annualization),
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
