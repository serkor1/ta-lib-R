#' @export
#' @family Overlap Studies
#'
#' @title Chande Kroll Stop
#' @templateVar .title Chande Kroll Stop
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chande_kroll_stop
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
#' @param multiplier ([double]). ATR multiplier. Defaults to `1`.
#' @param stopPeriod ([integer]). Stop window. Defaults to `9`.
#' @template returns
chande_kroll_stop <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("chande_kroll_stop")
}

#' @export
#' @usage NULL
#' @rdname chande_kroll_stop
#'
#' @aliases chande_kroll_stop
CKSP <- chande_kroll_stop

#' @export
#' @usage NULL
#' @rdname chande_kroll_stop
#'
#' @aliases chande_kroll_stop
chandeKrollStop <- chande_kroll_stop

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.default <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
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
		C_impl_ta_CKSP,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(stopPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chande_kroll_stop.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chande_kroll_stop.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.xts <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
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
		chande_kroll_stop.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CKSP_lookback <- chandeKrollStop_lookback <- chande_kroll_stop_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CKSP_lookback,
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(stopPeriod)
	)
}
