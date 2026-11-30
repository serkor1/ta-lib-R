#' @export
#' @family Rolling Statistics
#'
#' @title Rolling Excess Kurtosis
#' @templateVar .title Rolling Excess Kurtosis
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rolling_excess_kurtosis
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template rolling_description
#'
#' @template rolling_returns
rolling_excess_kurtosis <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	UseMethod("rolling_excess_kurtosis")
}

#' @export
#' @usage NULL
#' @rdname rolling_excess_kurtosis
#'
#' @aliases rolling_excess_kurtosis
KURTOSIS <- rolling_excess_kurtosis

#' @export
#' @usage NULL
#' @rdname rolling_excess_kurtosis
#'
#' @aliases rolling_excess_kurtosis
rollingExcessKurtosis <- rolling_excess_kurtosis

#' @usage NULL
#' @aliases rolling_excess_kurtosis
#'
#' @export
rolling_excess_kurtosis.default <- function(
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

	## strip talib-produced leading NAs
	lookback <- attr(x, "lookback", exact = TRUE)
	lead <- if (is.null(lookback)) 0L else as.integer(lookback)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_KURTOSIS,
		## splice:call:start
		as.double(x),
		as.integer(timePeriod),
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
#' @aliases rolling_excess_kurtosis
#'
#' @export
rolling_excess_kurtosis.numeric <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	## calculate indicator and
	## return as data.frame
	x <- rolling_excess_kurtosis.default(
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
#' @aliases rolling_excess_kurtosis
#'
#' @export
rolling_excess_kurtosis.xts <- function(
	x,
	timePeriod = 30,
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
		C_impl_ta_KURTOSIS,
		as.double(x),
		as.integer(timePeriod),
		as.integer(lead),
		as.logical(na.bridge)
	)

	## readd the index
	set_index(x, x_names)

	## return indicator
	as.xts(x)
}

#' @usage NULL
KURTOSIS_lookback <- rollingExcessKurtosis_lookback <- rolling_excess_kurtosis_lookback <- function(
	x,
	timePeriod = 30,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KURTOSIS_lookback,
		as.integer(timePeriod)
	)
}
