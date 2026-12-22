#' @export
#' @family Volatility Indicators
#'
#' @title Chaikin's Volatility
#' @templateVar .title Chaikin's Volatility
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chaikins_volatility
#' @templateVar .family Volatility Indicators
#' @templateVar .formula ~high + low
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
#' @param rocPeriod ([integer]). Number of bars the rate of change reaches back. Defaults to `10`.
#' @template returns
chaikins_volatility <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("chaikins_volatility")
}

#' @export
#' @usage NULL
#' @rdname chaikins_volatility
#'
#' @aliases chaikins_volatility
CVI <- chaikins_volatility

#' @export
#' @usage NULL
#' @rdname chaikins_volatility
#'
#' @aliases chaikins_volatility
chaikinsVolatility <- chaikins_volatility

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.default <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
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
		formula.default = ~ high + low,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CVI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(rocPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikins_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikins_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.xts <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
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
		chaikins_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CVI_lookback <- chaikinsVolatility_lookback <- chaikins_volatility_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CVI_lookback,
		as.integer(timePeriod),
		as.integer(rocPeriod)
	)
}
