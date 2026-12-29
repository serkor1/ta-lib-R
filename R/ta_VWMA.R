#' @export
#' @family Overlap Studies
#'
#' @title Volume Weighted Moving Average
#' @templateVar .title Volume Weighted Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun volume_weighted_moving_average
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close + volume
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
#' @param volume ([numeric]). The volume series. Defaults to the 'volume' column of the 'formula' selection.
#' @template returns
volume_weighted_moving_average <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	UseMethod("volume_weighted_moving_average")
}

#' @export
#' @usage NULL
#' @rdname volume_weighted_moving_average
#'
#' @aliases volume_weighted_moving_average
VWMA <- volume_weighted_moving_average

#' @export
#' @usage NULL
#' @rdname volume_weighted_moving_average
#'
#' @aliases volume_weighted_moving_average
volumeWeightedMovingAverage <- volume_weighted_moving_average

#' @usage NULL
#' @aliases volume_weighted_moving_average
#'
#' @export
volume_weighted_moving_average.default <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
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
		formula.default = if (missing(volume)) ~ close + volume else ~close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## fall back to the formula
	## column when 'volume' is
	## not explicitly passed
	if (missing(volume)) {
		volume <- constructed_series[[2]]
	}

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_VWMA,
		constructed_series[[1]],
		as.double(volume),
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
#' @aliases volume_weighted_moving_average
#'
#' @export
volume_weighted_moving_average.data.frame <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		volume_weighted_moving_average.default(
			x = x,
			volume = volume,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases volume_weighted_moving_average
#'
#' @export
volume_weighted_moving_average.matrix <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		volume_weighted_moving_average.default(
			x = x,
			volume = volume,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases volume_weighted_moving_average
#'
#' @export
volume_weighted_moving_average.xts <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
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
		volume_weighted_moving_average.default(
			x = x,
			volume = volume,
			timePeriod = timePeriod,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
#' @aliases volume_weighted_moving_average
#'
#' @export
volume_weighted_moving_average.numeric <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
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
		C_impl_ta_VWMA,
		as.double(x),
		as.double(volume),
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
VWMA_lookback <- volumeWeightedMovingAverage_lookback <- volume_weighted_moving_average_lookback <- function(
	x,
	formula,
	volume,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_VWMA_lookback,
		as.integer(timePeriod)
	)
}
