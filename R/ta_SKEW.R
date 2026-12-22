#' @export
#' @family Rolling Statistics
#'
#' @title Rolling Skewness
#' @templateVar .title Rolling Skewness
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rolling_skewness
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
#' @template rolling_description
#'
#' @template rolling_returns
rolling_skewness <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	UseMethod("rolling_skewness")
}

#' @export
#' @usage NULL
#' @rdname rolling_skewness
#'
#' @aliases rolling_skewness
SKEW <- rolling_skewness

#' @export
#' @usage NULL
#' @rdname rolling_skewness
#'
#' @aliases rolling_skewness
rollingSkewness <- rolling_skewness

#' @usage NULL
#' @aliases rolling_skewness
#'
#' @export
rolling_skewness.default <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## rolling statistics are univariate -
	## multi-column input is rejected instead
	## of being flattened column-major
	assert(
		x = NCOL(x) == 1L,
		call = sys.call(sys.parent()),
		"Expected 'x' to be univariate.",
		paste0("Got ", NCOL(x), " columns.")
	)

	## calculate indicator and
	## return as data.frame
	x <- as.matrix(
		.Call(
			C_impl_ta_SKEW,
			## splice:call:start
			as.double(x),
			as.integer(timePeriod),
			## splice:call:end
			as.integer(get_lead(x)),
			as.logical(na.bridge)
		)
	)

	## strip dimensions
	## while preserving
	## attributes
	dim(x) <- NULL
	class(x) <- NULL

	## return indicator
	x
}

#' @usage NULL
#' @aliases rolling_skewness
#'
#' @export
rolling_skewness.numeric <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## calculate indicator and
	## return as data.frame
	x <- rolling_skewness.default(
		x = x,
		timePeriod = timePeriod,
		na.bridge = na.bridge
	)

	## strip dimensions
	## while preserving
	## attributes
	dim(x) <- NULL

	## return indicator
	x
}

#' @usage NULL
#' @aliases rolling_skewness
#'
#' @export
rolling_skewness.xts <- function(
	x,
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

	## rolling statistics are univariate -
	## multi-column input is rejected instead
	## of being flattened column-major
	assert(
		x = NCOL(x) == 1L,
		call = sys.call(sys.parent()),
		"Expected 'x' to be univariate.",
		paste0("Got ", NCOL(x), " columns.")
	)

	## extract the index
	## for later attachment
	x_names <- index(x)

	## extract the user attributes (src, updated, ...)
	## before 'x' is overwritten by the indicator
	x_attributes <- xts::xtsAttributes(x)

	## calculate indicator and
	## return as <xts>
	x <- .Call(
		C_impl_ta_SKEW,
		as.double(x),
		as.integer(timePeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	## readd the index
	attr(x, "index") <- x_names

	## return indicator
	as.xts(x, attributes = x_attributes)
}

#' @usage NULL
SKEW_lookback <- rollingSkewness_lookback <- rolling_skewness_lookback <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SKEW_lookback,
		as.integer(timePeriod)
	)
}
