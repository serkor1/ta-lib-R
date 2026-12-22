#' @export
#' @family Overlap Studies
#'
#' @title Parabolic SAR - Extended
#' @templateVar .title Parabolic SAR - Extended
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun extended_parabolic_stop_and_reverse
#' @templateVar .family Overlap Studies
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
#' @param startValue ([double]). Start value and direction. 0 for Auto, >0 for Long, <0 for Short. Defaults to `0`.
#' @param offsetOnReverse ([double]). Percent offset added/removed to initial stop on short/long reversal. Defaults to `0`.
#' @param afInitLong ([double]). Acceleration Factor initial value for the Long direction. Defaults to `0.02`.
#' @param afLong ([double]). Acceleration Factor for the Long direction. Defaults to `0.02`.
#' @param afMaxLong ([double]). Acceleration Factor maximum value for the Long direction. Defaults to `0.2`.
#' @param afInitShort ([double]). Acceleration Factor initial value for the Short direction. Defaults to `0.02`.
#' @param afShort ([double]). Acceleration Factor for the Short direction. Defaults to `0.02`.
#' @param afMaxShort ([double]). Acceleration Factor maximum value for the Short direction. Defaults to `0.2`.
#' @template returns
extended_parabolic_stop_and_reverse <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
	na.bridge = FALSE,
	...
) {
	UseMethod("extended_parabolic_stop_and_reverse")
}

#' @export
#' @usage NULL
#' @rdname extended_parabolic_stop_and_reverse
#'
#' @aliases extended_parabolic_stop_and_reverse
SAREXT <- extended_parabolic_stop_and_reverse

#' @export
#' @usage NULL
#' @rdname extended_parabolic_stop_and_reverse
#'
#' @aliases extended_parabolic_stop_and_reverse
extendedParabolicStopAndReverse <- extended_parabolic_stop_and_reverse

#' @usage NULL
#' @aliases extended_parabolic_stop_and_reverse
#'
#' @export
extended_parabolic_stop_and_reverse.default <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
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
		C_impl_ta_SAREXT,
		constructed_series[[1]],
		constructed_series[[2]],
		as.double(startValue),
		as.double(offsetOnReverse),
		as.double(afInitLong),
		as.double(afLong),
		as.double(afMaxLong),
		as.double(afInitShort),
		as.double(afShort),
		as.double(afMaxShort),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases extended_parabolic_stop_and_reverse
#'
#' @export
extended_parabolic_stop_and_reverse.data.frame <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		extended_parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			startValue = startValue,
			offsetOnReverse = offsetOnReverse,
			afInitLong = afInitLong,
			afLong = afLong,
			afMaxLong = afMaxLong,
			afInitShort = afInitShort,
			afShort = afShort,
			afMaxShort = afMaxShort,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases extended_parabolic_stop_and_reverse
#'
#' @export
extended_parabolic_stop_and_reverse.matrix <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		extended_parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			startValue = startValue,
			offsetOnReverse = offsetOnReverse,
			afInitLong = afInitLong,
			afLong = afLong,
			afMaxLong = afMaxLong,
			afInitShort = afInitShort,
			afShort = afShort,
			afMaxShort = afMaxShort,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases extended_parabolic_stop_and_reverse
#'
#' @export
extended_parabolic_stop_and_reverse.xts <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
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
		extended_parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			startValue = startValue,
			offsetOnReverse = offsetOnReverse,
			afInitLong = afInitLong,
			afLong = afLong,
			afMaxLong = afMaxLong,
			afInitShort = afInitShort,
			afShort = afShort,
			afMaxShort = afMaxShort,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SAREXT_lookback <- extendedParabolicStopAndReverse_lookback <- extended_parabolic_stop_and_reverse_lookback <- function(
	x,
	formula,
	startValue = 0,
	offsetOnReverse = 0,
	afInitLong = 0.02,
	afLong = 0.02,
	afMaxLong = 0.2,
	afInitShort = 0.02,
	afShort = 0.02,
	afMaxShort = 0.2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SAREXT_lookback,
		as.double(startValue),
		as.double(offsetOnReverse),
		as.double(afInitLong),
		as.double(afLong),
		as.double(afMaxLong),
		as.double(afInitShort),
		as.double(afShort),
		as.double(afMaxShort)
	)
}
