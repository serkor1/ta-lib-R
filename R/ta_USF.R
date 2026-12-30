#' @export
#' @family Overlap Studies
#'
#' @title Ehlers Ultimate Smoother
#' @templateVar .title Ehlers Ultimate Smoother
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ehlers_ultimate_smoother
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
#' @details
#' When passed without 'x', [ehlers_ultimate_smoother] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
ehlers_ultimate_smoother <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing ehlers_ultimate_smoother functions
	## as a Moving Average Specification
	if (missing(x)) {
		## construct Moving Average specification
		## from call
		x <- structure(
			list(
				timePeriod = if (missing(timePeriod)) {
					20L
				} else {
					as.integer(timePeriod)
				},
				maType = 15L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("ehlers_ultimate_smoother")
}

#' @export
#' @usage NULL
#' @rdname ehlers_ultimate_smoother
#'
#' @aliases ehlers_ultimate_smoother
USF <- ehlers_ultimate_smoother

#' @export
#' @usage NULL
#' @rdname ehlers_ultimate_smoother
#'
#' @aliases ehlers_ultimate_smoother
ehlersUltimateSmoother <- ehlers_ultimate_smoother

#' @usage NULL
#' @aliases ehlers_ultimate_smoother
#'
#' @export
ehlers_ultimate_smoother.default <- function(
	x,
	formula,
	timePeriod = 20,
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
		formula.default = ~close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_USF,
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
#' @aliases ehlers_ultimate_smoother
#'
#' @export
ehlers_ultimate_smoother.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ehlers_ultimate_smoother.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_ultimate_smoother
#'
#' @export
ehlers_ultimate_smoother.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ehlers_ultimate_smoother.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_ultimate_smoother
#'
#' @export
ehlers_ultimate_smoother.xts <- function(
	x,
	formula,
	timePeriod = 20,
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
		ehlers_ultimate_smoother.default(
			x = x,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
#' @aliases ehlers_ultimate_smoother
#'
#' @export
ehlers_ultimate_smoother.numeric <- function(
	x,
	formula,
	timePeriod = 20,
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
		C_impl_ta_USF,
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

#' @usage NULL
USF_lookback <- ehlersUltimateSmoother_lookback <- ehlers_ultimate_smoother_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_USF_lookback,
		as.integer(timePeriod)
	)
}
