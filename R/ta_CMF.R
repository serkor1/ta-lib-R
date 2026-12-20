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
	cols,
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
	cols,
	timePeriod = 20,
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
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikin_money_flow
#'
#' @export
chaikin_money_flow.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikin_money_flow.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikin_money_flow.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 20,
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
		chaikin_money_flow.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CMF_lookback,
		as.integer(timePeriod)
	)
}
