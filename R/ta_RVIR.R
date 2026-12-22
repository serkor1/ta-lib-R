#' @export
#' @family Volatility Indicators
#'
#' @title Relative Volatility Index, refined high/low form
#' @templateVar .title Relative Volatility Index, refined high/low form
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun relative_volatility_index_refined_high_low_form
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
#' @param stddevPeriod ([integer]). Time period of the standard deviation. Defaults to `10`.
#' @template returns
relative_volatility_index_refined_high_low_form <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("relative_volatility_index_refined_high_low_form")
}

#' @export
#' @usage NULL
#' @rdname relative_volatility_index_refined_high_low_form
#'
#' @aliases relative_volatility_index_refined_high_low_form
RVIR <- relative_volatility_index_refined_high_low_form

#' @export
#' @usage NULL
#' @rdname relative_volatility_index_refined_high_low_form
#'
#' @aliases relative_volatility_index_refined_high_low_form
relativeVolatilityIndexRefinedHighLowForm <- relative_volatility_index_refined_high_low_form

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.default <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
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
		C_impl_ta_RVIR,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(stddevPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.xts <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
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
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
RVIR_lookback <- relativeVolatilityIndexRefinedHighLowForm_lookback <- relative_volatility_index_refined_high_low_form_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RVIR_lookback,
		as.integer(timePeriod),
		as.integer(stddevPeriod)
	)
}
