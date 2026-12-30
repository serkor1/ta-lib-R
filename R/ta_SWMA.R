#' @export
#' @family Overlap Studies
#'
#' @title Symmetrically Weighted Moving Average
#' @templateVar .title Symmetrically Weighted Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun symmetrically_weighted_moving_average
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
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
symmetrically_weighted_moving_average <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("symmetrically_weighted_moving_average")
}

#' @export
#' @usage NULL
#' @rdname symmetrically_weighted_moving_average
#'
#' @aliases symmetrically_weighted_moving_average
SWMA <- symmetrically_weighted_moving_average

#' @export
#' @usage NULL
#' @rdname symmetrically_weighted_moving_average
#'
#' @aliases symmetrically_weighted_moving_average
symmetricallyWeightedMovingAverage <- symmetrically_weighted_moving_average

#' @usage NULL
#' @aliases symmetrically_weighted_moving_average
#'
#' @export
symmetrically_weighted_moving_average.default <- function(
	x,
	formula,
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
		C_impl_ta_SWMA,
		constructed_series[[1]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases symmetrically_weighted_moving_average
#'
#' @export
symmetrically_weighted_moving_average.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		symmetrically_weighted_moving_average.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases symmetrically_weighted_moving_average
#'
#' @export
symmetrically_weighted_moving_average.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		symmetrically_weighted_moving_average.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases symmetrically_weighted_moving_average
#'
#' @export
symmetrically_weighted_moving_average.xts <- function(
	x,
	formula,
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
		symmetrically_weighted_moving_average.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SWMA_lookback <- symmetricallyWeightedMovingAverage_lookback <- symmetrically_weighted_moving_average_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SWMA_lookback
	)
}

#' @usage NULL
#' @aliases symmetrically_weighted_moving_average
#'
#' @export
symmetrically_weighted_moving_average.numeric <- function(
	x,
	formula,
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
		C_impl_ta_SWMA,
		as.double(x),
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
