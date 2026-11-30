#' @export
#' @family Rolling Statistics
#'
#' @title Percentile (nearest rank)
#' @templateVar .title Percentile (nearest rank)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rolling_percentile
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template rolling_description
#' @param percentile ([double]). Percentile to report. Defaults to `50`.
#' @template rolling_returns
rolling_percentile <- function(
	x,
	timePeriod = 100,
	percentile = 50,
	na.bridge = FALSE,
	...
) {
	UseMethod("rolling_percentile")
}

#' @export
#' @usage NULL
#' @rdname rolling_percentile
#'
#' @aliases rolling_percentile
PERCENTILE <- rolling_percentile

#' @export
#' @usage NULL
#' @rdname rolling_percentile
#'
#' @aliases rolling_percentile
rollingPercentile <- rolling_percentile

#' @usage NULL
#' @aliases rolling_percentile
#'
#' @export
rolling_percentile.default <- function(
	x,
	timePeriod = 100,
	percentile = 50,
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

	## strip talib-produced leading NAs
	lookback <- attr(x, "lookback", exact = TRUE)
	lead <- if (is.null(lookback)) 0L else as.integer(lookback)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_PERCENTILE,
		## splice:call:start
		as.double(x),
		as.integer(timePeriod),
		as.double(percentile),
		## splice:call:end
		as.integer(lead),
		as.logical(na.bridge)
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
#' @aliases rolling_percentile
#'
#' @export
rolling_percentile.numeric <- function(
	x,
	timePeriod = 100,
	percentile = 50,
	na.bridge = FALSE,
	...
) {
	## calculate indicator and
	## return as data.frame
	x <- rolling_percentile.default(
		x = x,
		timePeriod = timePeriod,
		percentile = percentile,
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
#' @aliases rolling_percentile
#'
#' @export
rolling_percentile.xts <- function(
	x,
	timePeriod = 100,
	percentile = 50,
	na.bridge = FALSE,
	...
) {
	assert_xts()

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

	## strip talib-produced leading NAs
	lookback <- attr(x, "lookback", exact = TRUE)
	lead <- if (is.null(lookback)) 0L else as.integer(lookback)

	## calculate indicator and
	## return as <xts>
	x <- .Call(
		C_impl_ta_PERCENTILE,
		as.double(x),
		as.integer(timePeriod),
		as.double(percentile),
		as.integer(lead),
		as.logical(na.bridge)
	)

	## readd the index
	set_index(x, x_names)

	## return indicator
	as.xts(x)
}

#' @usage NULL
PERCENTILE_lookback <- rollingPercentile_lookback <- rolling_percentile_lookback <- function(
	x,
	timePeriod = 100,
	percentile = 50,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PERCENTILE_lookback,
		as.integer(timePeriod),
		as.double(percentile)
	)
}
