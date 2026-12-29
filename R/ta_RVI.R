#' @export
#' @family Volatility Indicators
#'
#' @title Relative Volatility Index
#' @templateVar .title Relative Volatility Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun relative_volatility_index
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
#' @param stddevPeriod ([integer]). Time period of the standard deviation. Defaults to `10`.
#' @template returns
relative_volatility_index <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("relative_volatility_index")
}

#' @export
#' @usage NULL
#' @rdname relative_volatility_index
#'
#' @aliases relative_volatility_index
RVI <- relative_volatility_index

#' @export
#' @usage NULL
#' @rdname relative_volatility_index
#'
#' @aliases relative_volatility_index
relativeVolatilityIndex <- relative_volatility_index

#' @usage NULL
#' @aliases relative_volatility_index
#'
#' @export
relative_volatility_index.default <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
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
		C_impl_ta_RVI,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(stddevPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases relative_volatility_index
#'
#' @export
relative_volatility_index.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volatility_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index
#'
#' @export
relative_volatility_index.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volatility_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index
#'
#' @export
relative_volatility_index.xts <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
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
		relative_volatility_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
RVI_lookback <- relativeVolatilityIndex_lookback <- relative_volatility_index_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RVI_lookback,
		as.integer(timePeriod),
		as.integer(stddevPeriod)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index
#'
#' @export
relative_volatility_index.numeric <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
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
		C_impl_ta_RVI,
		as.double(x),
		as.integer(timePeriod),
		as.integer(stddevPeriod),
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
