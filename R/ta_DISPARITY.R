#' @export
#' @family Momentum Indicators
#'
#' @title Disparity Index
#' @templateVar .title Disparity Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun disparity_index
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
#' @param maType ([integer]). Type of Moving Average. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
disparity_index <- function(
	x,
	formula,
	timePeriod = 20,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("disparity_index")
}

#' @export
#' @usage NULL
#' @rdname disparity_index
#'
#' @aliases disparity_index
DISPARITY <- disparity_index

#' @export
#' @usage NULL
#' @rdname disparity_index
#'
#' @aliases disparity_index
disparityIndex <- disparity_index

#' @usage NULL
#' @aliases disparity_index
#'
#' @export
disparity_index.default <- function(
	x,
	formula,
	timePeriod = 20,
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
		C_impl_ta_DISPARITY,
		constructed_series[[1]],
		as.integer(timePeriod),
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
#' @aliases disparity_index
#'
#' @export
disparity_index.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		disparity_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases disparity_index
#'
#' @export
disparity_index.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		disparity_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases disparity_index
#'
#' @export
disparity_index.xts <- function(
	x,
	formula,
	timePeriod = 20,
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
		disparity_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
DISPARITY_lookback <- disparityIndex_lookback <- disparity_index_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_DISPARITY_lookback,
		as.integer(timePeriod),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases disparity_index
#'
#' @export
disparity_index.numeric <- function(
	x,
	formula,
	timePeriod = 20,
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
		C_impl_ta_DISPARITY,
		as.double(x),
		as.integer(timePeriod),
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
