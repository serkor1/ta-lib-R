#' @export
#' @family Volume Indicators
#'
#' @title Chaikin Money Flow
#' @templateVar .title Chaikin Money Flow
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chaikin_money_flow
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
chaikin_money_flow <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("chaikin_money_flow")
}

#' @export
#' @usage NULL
#' @rdname chaikin_money_flow
#'
#' @aliases chaikin_money_flow
CMF <- chaikin_money_flow

#' @export
#' @usage NULL
#' @rdname chaikin_money_flow
#'
#' @aliases chaikin_money_flow
chaikinMoneyFlow <- chaikin_money_flow

#' @usage NULL
#' @aliases chaikin_money_flow
#'
#' @export
chaikin_money_flow.default <- function(
	x,
	formula,
	timePeriod = 20,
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
		C_impl_ta_CMF,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikin_money_flow
#'
#' @export
chaikin_money_flow.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikin_money_flow.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_money_flow
#'
#' @export
chaikin_money_flow.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikin_money_flow.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikin_money_flow
#'
#' @export
chaikin_money_flow.xts <- function(
	x,
	formula,
	timePeriod = 20,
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
		chaikin_money_flow.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CMF_lookback <- chaikinMoneyFlow_lookback <- chaikin_money_flow_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CMF_lookback,
		as.integer(timePeriod)
	)
}
