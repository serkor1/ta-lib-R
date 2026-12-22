#' @export
#' @family Volume Indicators
#'
#' @title Chaikin A/D Line
#' @templateVar .title Chaikin A/D Line
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chaikin_accumulation_distribution_line
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + close + volume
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
#'
#' @template returns
chaikin_accumulation_distribution_line <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("chaikin_accumulation_distribution_line")
}

#' @export
#' @usage NULL
#' @rdname chaikin_accumulation_distribution_line
#'
#' @aliases chaikin_accumulation_distribution_line
AD <- chaikin_accumulation_distribution_line

#' @export
#' @usage NULL
#' @rdname chaikin_accumulation_distribution_line
#'
#' @aliases chaikin_accumulation_distribution_line
chaikinAccumulationDistributionLine <- chaikin_accumulation_distribution_line

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_line
#'
#' @export
chaikin_accumulation_distribution_line.default <- function(
	x,
	formula,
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
		formula.default = ~ high + low + close + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_AD,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_line
#'
#' @export
chaikin_accumulation_distribution_line.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikin_accumulation_distribution_line.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_line
#'
#' @export
chaikin_accumulation_distribution_line.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikin_accumulation_distribution_line.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_accumulation_distribution_line
#'
#' @export
chaikin_accumulation_distribution_line.xts <- function(
	x,
	formula,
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
		chaikin_accumulation_distribution_line.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
AD_lookback <- chaikinAccumulationDistributionLine_lookback <- chaikin_accumulation_distribution_line_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_AD_lookback
	)
}
