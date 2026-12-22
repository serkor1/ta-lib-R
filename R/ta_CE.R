#' @export
#' @family Overlap Studies
#'
#' @title Chandelier Exit
#' @templateVar .title Chandelier Exit
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chandelier_exit
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~high + low + close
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
#' @param multiplier ([double]). ATR multiplier. Defaults to `3`.
#' @template returns
chandelier_exit <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	UseMethod("chandelier_exit")
}

#' @export
#' @usage NULL
#' @rdname chandelier_exit
#'
#' @aliases chandelier_exit
CE <- chandelier_exit

#' @export
#' @usage NULL
#' @rdname chandelier_exit
#'
#' @aliases chandelier_exit
chandelierExit <- chandelier_exit

#' @usage NULL
#' @aliases chandelier_exit
#'
#' @export
chandelier_exit.default <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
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
		formula.default = ~ high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CE,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chandelier_exit
#'
#' @export
chandelier_exit.data.frame <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chandelier_exit.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chandelier_exit
#'
#' @export
chandelier_exit.matrix <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chandelier_exit.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chandelier_exit
#'
#' @export
chandelier_exit.xts <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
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
		chandelier_exit.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CE_lookback <- chandelierExit_lookback <- chandelier_exit_lookback <- function(
	x,
	formula,
	timePeriod = 22,
	multiplier = 3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CE_lookback,
		as.integer(timePeriod),
		as.double(multiplier)
	)
}
