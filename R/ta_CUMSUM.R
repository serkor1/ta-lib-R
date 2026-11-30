#' @export
#' @family Rolling Statistics
#'
#' @title Cumulative Sum
#' @templateVar .title Cumulative Sum
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rolling_cumulative_sum
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template rolling_description
#'
#' @template rolling_returns
rolling_cumulative_sum <- function(
	x,
	na.bridge = FALSE,
	...
) {
	UseMethod("rolling_cumulative_sum")
}

#' @export
#' @usage NULL
#' @rdname rolling_cumulative_sum
#'
#' @aliases rolling_cumulative_sum
CUMSUM <- rolling_cumulative_sum

#' @export
#' @usage NULL
#' @rdname rolling_cumulative_sum
#'
#' @aliases rolling_cumulative_sum
rollingCumulativeSum <- rolling_cumulative_sum

#' @usage NULL
#' @aliases rolling_cumulative_sum
#'
#' @export
rolling_cumulative_sum.default <- function(
	x,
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
		C_impl_ta_CUMSUM,
		## splice:call:start
		as.double(x),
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
#' @aliases rolling_cumulative_sum
#'
#' @export
rolling_cumulative_sum.numeric <- function(
	x,
	na.bridge = FALSE,
	...
) {
	## calculate indicator and
	## return as data.frame
	x <- rolling_cumulative_sum.default(
		x = x,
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
#' @aliases rolling_cumulative_sum
#'
#' @export
rolling_cumulative_sum.xts <- function(
	x,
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
		C_impl_ta_CUMSUM,
		as.double(x),
		as.integer(lead),
		as.logical(na.bridge)
	)

	## readd the index
	set_index(x, x_names)

	## return indicator
	as.xts(x)
}

#' @usage NULL
CUMSUM_lookback <- rollingCumulativeSum_lookback <- rolling_cumulative_sum_lookback <- function(
	x,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CUMSUM_lookback
	)
}
