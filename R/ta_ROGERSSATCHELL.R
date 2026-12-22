#' @export
#' @family Volatility Indicators
#'
#' @title Rogers-Satchell Volatility
#' @templateVar .title Rogers-Satchell Volatility
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rogers_satchell_volatility
#' @templateVar .family Volatility Indicators
#' @templateVar .formula ~open + high + low + close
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
#' @param annualization ([double]). Periods per year; 1 leaves the per-bar figure. Defaults to `252`.
#' @template returns
rogers_satchell_volatility <- function(
	x,
	formula,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	UseMethod("rogers_satchell_volatility")
}

#' @export
#' @usage NULL
#' @rdname rogers_satchell_volatility
#'
#' @aliases rogers_satchell_volatility
ROGERSSATCHELL <- rogers_satchell_volatility

#' @export
#' @usage NULL
#' @rdname rogers_satchell_volatility
#'
#' @aliases rogers_satchell_volatility
rogersSatchellVolatility <- rogers_satchell_volatility

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.default <- function(
	x,
	formula,
	timePeriod = 10,
	annualization = 252,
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
		formula.default = ~ open + high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_ROGERSSATCHELL,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(timePeriod),
		as.double(annualization),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		rogers_satchell_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		rogers_satchell_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.xts <- function(
	x,
	formula,
	timePeriod = 10,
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

	as.xts(
		rogers_satchell_volatility.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ROGERSSATCHELL_lookback <- rogersSatchellVolatility_lookback <- rogers_satchell_volatility_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ROGERSSATCHELL_lookback,
		as.integer(timePeriod),
		as.double(annualization)
	)
}
