#' @export
#' @family Cycle Indicators
#'
#' @title Ehlers Roofing Filter
#' @templateVar .title Ehlers Roofing Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ehlers_roofing_filter
#' @templateVar .family Cycle Indicators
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
#' @param lowPassPeriod ([integer]). SuperSmoother critical period. Defaults to `10`.
#' @param highPassPeriod ([integer]). High-pass critical period. Defaults to `48`.
#' @template returns
ehlers_roofing_filter <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
	na.bridge = FALSE,
	...
) {
	UseMethod("ehlers_roofing_filter")
}

#' @export
#' @usage NULL
#' @rdname ehlers_roofing_filter
#'
#' @aliases ehlers_roofing_filter
ROOFING <- ehlers_roofing_filter

#' @export
#' @usage NULL
#' @rdname ehlers_roofing_filter
#'
#' @aliases ehlers_roofing_filter
ehlersRoofingFilter <- ehlers_roofing_filter

#' @usage NULL
#' @aliases ehlers_roofing_filter
#'
#' @export
ehlers_roofing_filter.default <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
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
		C_impl_ta_ROOFING,
		constructed_series[[1]],
		as.integer(lowPassPeriod),
		as.integer(highPassPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases ehlers_roofing_filter
#'
#' @export
ehlers_roofing_filter.data.frame <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ehlers_roofing_filter.default(
			x = x,
			formula = formula,
			lowPassPeriod = lowPassPeriod,
			highPassPeriod = highPassPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_roofing_filter
#'
#' @export
ehlers_roofing_filter.matrix <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ehlers_roofing_filter.default(
			x = x,
			formula = formula,
			lowPassPeriod = lowPassPeriod,
			highPassPeriod = highPassPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_roofing_filter
#'
#' @export
ehlers_roofing_filter.xts <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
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
		ehlers_roofing_filter.default(
			x = x,
			formula = formula,
			lowPassPeriod = lowPassPeriod,
			highPassPeriod = highPassPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ROOFING_lookback <- ehlersRoofingFilter_lookback <- ehlers_roofing_filter_lookback <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ROOFING_lookback,
		as.integer(lowPassPeriod),
		as.integer(highPassPeriod)
	)
}

#' @usage NULL
#' @aliases ehlers_roofing_filter
#'
#' @export
ehlers_roofing_filter.numeric <- function(
	x,
	formula,
	lowPassPeriod = 10,
	highPassPeriod = 48,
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
		C_impl_ta_ROOFING,
		as.double(x),
		as.integer(lowPassPeriod),
		as.integer(highPassPeriod),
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
