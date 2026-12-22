#' @export
#' @family Overlap Studies
#'
#' @title Parabolic SAR
#' @templateVar .title Parabolic SAR
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun parabolic_stop_and_reverse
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
#' @param accelerationFactor ([double]). Acceleration Factor used up to the Maximum value. Defaults to `0.02`.
#' @param afMaximum ([double]). Acceleration Factor Maximum value. Defaults to `0.2`.
#' @template returns
parabolic_stop_and_reverse <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	UseMethod("parabolic_stop_and_reverse")
}

#' @export
#' @usage NULL
#' @rdname parabolic_stop_and_reverse
#'
#' @aliases parabolic_stop_and_reverse
SAR <- parabolic_stop_and_reverse

#' @export
#' @usage NULL
#' @rdname parabolic_stop_and_reverse
#'
#' @aliases parabolic_stop_and_reverse
parabolicStopAndReverse <- parabolic_stop_and_reverse

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.default <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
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
		C_impl_ta_SAR,
		constructed_series[[1]],
		constructed_series[[2]],
		as.double(accelerationFactor),
		as.double(afMaximum),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.data.frame <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.matrix <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.xts <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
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
		parabolic_stop_and_reverse.default(
			x = x,
			formula = formula,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SAR_lookback <- parabolicStopAndReverse_lookback <- parabolic_stop_and_reverse_lookback <- function(
	x,
	formula,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SAR_lookback,
		as.double(accelerationFactor),
		as.double(afMaximum)
	)
}
