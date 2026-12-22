#' @export
#' @family Momentum Indicators
#'
#' @title Qstick
#' @templateVar .title Qstick
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun qstick
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~open + close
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
qstick <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("qstick")
}

#' @export
#' @usage NULL
#' @rdname qstick
#'
#' @aliases qstick
QSTICK <- qstick

#' @usage NULL
#' @aliases qstick
#'
#' @export
qstick.default <- function(
	x,
	formula,
	timePeriod = 10,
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
		formula.default = ~ open + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_QSTICK,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases qstick
#'
#' @export
qstick.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		qstick.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases qstick
#'
#' @export
qstick.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		qstick.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases qstick
#'
#' @export
qstick.xts <- function(
	x,
	formula,
	timePeriod = 10,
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
		qstick.default(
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
QSTICK_lookback <- qstick_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_QSTICK_lookback,
		as.integer(timePeriod)
	)
}
