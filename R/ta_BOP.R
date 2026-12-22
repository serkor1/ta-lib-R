#' @export
#' @family Momentum Indicators
#'
#' @title Balance Of Power
#' @templateVar .title Balance Of Power
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun balance_of_power
#' @templateVar .family Momentum Indicators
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
#'
#' @template returns
balance_of_power <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("balance_of_power")
}

#' @export
#' @usage NULL
#' @rdname balance_of_power
#'
#' @aliases balance_of_power
BOP <- balance_of_power

#' @export
#' @usage NULL
#' @rdname balance_of_power
#'
#' @aliases balance_of_power
balanceOfPower <- balance_of_power

#' @usage NULL
#' @aliases balance_of_power
#'
#' @export
balance_of_power.default <- function(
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
		formula.default = ~ open + high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_BOP,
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
#' @aliases balance_of_power
#'
#' @export
balance_of_power.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		balance_of_power.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases balance_of_power
#'
#' @export
balance_of_power.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		balance_of_power.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases balance_of_power
#'
#' @export
balance_of_power.xts <- function(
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
		balance_of_power.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
BOP_lookback <- balanceOfPower_lookback <- balance_of_power_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_BOP_lookback
	)
}
