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
	cols,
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
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula = cols,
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
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikins_volatility.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikins_volatility.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}

	as.xts(
		chaikins_volatility.default(
			x = x,
			cols = cols,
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
	cols,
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
