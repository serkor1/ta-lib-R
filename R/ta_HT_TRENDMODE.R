#' @export
#' @family Cycle Indicators
#'
#' @title Hilbert Transform - Trend vs Cycle Mode
#' @templateVar .title Hilbert Transform - Trend vs Cycle Mode
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun trend_cycle_mode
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
#'
#' @template returns
trend_cycle_mode <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("trend_cycle_mode")
}

#' @export
#' @usage NULL
#' @rdname trend_cycle_mode
#'
#' @aliases trend_cycle_mode
HT_TRENDMODE <- trend_cycle_mode

#' @export
#' @usage NULL
#' @rdname trend_cycle_mode
#'
#' @aliases trend_cycle_mode
trendCycleMode <- trend_cycle_mode

#' @usage NULL
#' @aliases trend_cycle_mode
#'
#' @export
trend_cycle_mode.default <- function(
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
		C_impl_ta_HT_TRENDMODE,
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
#' @aliases trend_cycle_mode
#'
#' @export
trend_cycle_mode.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		trend_cycle_mode.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trend_cycle_mode
#'
#' @export
trend_cycle_mode.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		trend_cycle_mode.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trend_cycle_mode
#'
#' @export
trend_cycle_mode.xts <- function(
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
		trend_cycle_mode.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HT_TRENDMODE_lookback <- trendCycleMode_lookback <- trend_cycle_mode_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HT_TRENDMODE_lookback
	)
}

#' @usage NULL
#' @aliases trend_cycle_mode
#'
#' @export
trend_cycle_mode.numeric <- function(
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
		C_impl_ta_HT_TRENDMODE,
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
