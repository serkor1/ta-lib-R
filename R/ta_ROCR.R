#' @export
#' @family Momentum Indicators
#'
#' @title Rate of change ratio: (price/prevPrice)
#' @templateVar .title Rate of change ratio: (price/prevPrice)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ratio_of_change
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
ratio_of_change <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("ratio_of_change")
}

#' @export
#' @usage NULL
#' @rdname ratio_of_change
#'
#' @aliases ratio_of_change
ROCR <- ratio_of_change

#' @export
#' @usage NULL
#' @rdname ratio_of_change
#'
#' @aliases ratio_of_change
ratioOfChange <- ratio_of_change

#' @usage NULL
#' @aliases ratio_of_change
#'
#' @export
ratio_of_change.default <- function(
	x,
	formula,
	timePeriod = 10,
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
		C_impl_ta_ROCR,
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
#' @aliases ratio_of_change
#'
#' @export
ratio_of_change.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ratio_of_change.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ratio_of_change
#'
#' @export
ratio_of_change.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ratio_of_change.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ratio_of_change
#'
#' @export
ratio_of_change.xts <- function(
	x,
	formula,
	timePeriod = 10,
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
		ratio_of_change.default(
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
ROCR_lookback <- ratioOfChange_lookback <- ratio_of_change_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ROCR_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases ratio_of_change
#'
#' @export
ratio_of_change.numeric <- function(
	x,
	formula,
	timePeriod = 10,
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
		C_impl_ta_ROCR,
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
