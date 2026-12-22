#' @export
#' @family Rolling Statistics
#'
#' @title Rolling Sharpe Ratio
#' @templateVar .title Rolling Sharpe Ratio
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rolling_sharpe_ratio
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
#' @param riskFreeRatePerBar ([double]). Risk-free return per bar. Defaults to `0`.
#' @param annualization ([double]). Bars per year. Defaults to `252`.
#' @template rolling_returns
rolling_sharpe_ratio <- function(
	x,
	timePeriod = 20,
	riskFreeRatePerBar = 0,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	UseMethod("rolling_sharpe_ratio")
}

#' @export
#' @usage NULL
#' @rdname rolling_sharpe_ratio
#'
#' @aliases rolling_sharpe_ratio
SHARPE <- rolling_sharpe_ratio

#' @export
#' @usage NULL
#' @rdname rolling_sharpe_ratio
#'
#' @aliases rolling_sharpe_ratio
rollingSharpeRatio <- rolling_sharpe_ratio

#' @usage NULL
#' @aliases rolling_sharpe_ratio
#'
#' @export
rolling_sharpe_ratio.default <- function(
	x,
	timePeriod = 20,
	riskFreeRatePerBar = 0,
	annualization = 252,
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
			C_impl_ta_SHARPE,
			## splice:call:start
			as.double(x),
			as.integer(timePeriod),
			as.double(riskFreeRatePerBar),
			as.double(annualization),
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
#' @aliases rolling_sharpe_ratio
#'
#' @export
rolling_sharpe_ratio.numeric <- function(
	x,
	timePeriod = 20,
	riskFreeRatePerBar = 0,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	## calculate indicator and
	## return as data.frame
	x <- rolling_sharpe_ratio.default(
		x = x,
		timePeriod = timePeriod,
		riskFreeRatePerBar = riskFreeRatePerBar,
		annualization = annualization,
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
#' @aliases rolling_sharpe_ratio
#'
#' @export
rolling_sharpe_ratio.xts <- function(
	x,
	timePeriod = 20,
	riskFreeRatePerBar = 0,
	annualization = 252,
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
		C_impl_ta_SHARPE,
		as.double(x),
		as.integer(timePeriod),
		as.double(riskFreeRatePerBar),
		as.double(annualization),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	## readd the index
	attr(x, "index") <- x_names

	## return indicator
	as.xts(x, attributes = x_attributes)
}

#' @usage NULL
SHARPE_lookback <- rollingSharpeRatio_lookback <- rolling_sharpe_ratio_lookback <- function(
	x,
	timePeriod = 20,
	riskFreeRatePerBar = 0,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SHARPE_lookback,
		as.integer(timePeriod),
		as.double(riskFreeRatePerBar),
		as.double(annualization)
	)
}
