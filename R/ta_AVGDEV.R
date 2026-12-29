#' @export
#' @family Price Transform
#'
#' @title Average Deviation
#' @templateVar .title Average Deviation
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun average_deviation
#' @templateVar .family Price Transform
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
average_deviation <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("average_deviation")
}

#' @export
#' @usage NULL
#' @rdname average_deviation
#'
#' @aliases average_deviation
AVGDEV <- average_deviation

#' @export
#' @usage NULL
#' @rdname average_deviation
#'
#' @aliases average_deviation
averageDeviation <- average_deviation

#' @usage NULL
#' @aliases average_deviation
#'
#' @export
average_deviation.default <- function(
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
		C_impl_ta_AVGDEV,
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
#' @aliases average_deviation
#'
#' @export
average_deviation.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		average_deviation.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases average_deviation
#'
#' @export
average_deviation.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		average_deviation.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases average_deviation
#'
#' @export
average_deviation.xts <- function(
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
		average_deviation.default(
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
AVGDEV_lookback <- averageDeviation_lookback <- average_deviation_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_AVGDEV_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases average_deviation
#'
#' @export
average_deviation.numeric <- function(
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
		C_impl_ta_AVGDEV,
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
