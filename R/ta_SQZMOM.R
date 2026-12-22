#' @export
#' @family Momentum Indicators
#'
#' @title Squeeze Momentum and Level
#' @templateVar .title Squeeze Momentum and Level
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun squeeze_momentum_and_level
#' @templateVar .family Momentum Indicators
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
#' @param bbPeriod ([integer]). Period of the Bollinger Bands. Defaults to `20`.
#' @param deviations ([double]). Deviation multiplier for both Bollinger Bands. Defaults to `2`.
#' @param kcPeriod ([integer]). Period of the Keltner Channel, and of the momentum regression. Defaults to `20`.
#' @param wideFactor ([double]). Keltner width for the widest compression test. Defaults to `2`.
#' @param normalFactor ([double]). Keltner width for the classic squeeze test. Defaults to `1.5`.
#' @param narrowFactor ([double]). Keltner width for the tightest compression test. Defaults to `1`.
#' @template returns
squeeze_momentum_and_level <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
	na.bridge = FALSE,
	...
) {
	UseMethod("squeeze_momentum_and_level")
}

#' @export
#' @usage NULL
#' @rdname squeeze_momentum_and_level
#'
#' @aliases squeeze_momentum_and_level
SQZMOM <- squeeze_momentum_and_level

#' @export
#' @usage NULL
#' @rdname squeeze_momentum_and_level
#'
#' @aliases squeeze_momentum_and_level
squeezeMomentumAndLevel <- squeeze_momentum_and_level

#' @usage NULL
#' @aliases squeeze_momentum_and_level
#'
#' @export
squeeze_momentum_and_level.default <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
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
		C_impl_ta_SQZMOM,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(bbPeriod),
		as.double(deviations),
		as.integer(kcPeriod),
		as.double(wideFactor),
		as.double(normalFactor),
		as.double(narrowFactor),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases squeeze_momentum_and_level
#'
#' @export
squeeze_momentum_and_level.data.frame <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		squeeze_momentum_and_level.default(
			x = x,
			formula = formula,
			bbPeriod = bbPeriod,
			deviations = deviations,
			kcPeriod = kcPeriod,
			wideFactor = wideFactor,
			normalFactor = normalFactor,
			narrowFactor = narrowFactor,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases squeeze_momentum_and_level
#'
#' @export
squeeze_momentum_and_level.matrix <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		squeeze_momentum_and_level.default(
			x = x,
			formula = formula,
			bbPeriod = bbPeriod,
			deviations = deviations,
			kcPeriod = kcPeriod,
			wideFactor = wideFactor,
			normalFactor = normalFactor,
			narrowFactor = narrowFactor,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases squeeze_momentum_and_level
#'
#' @export
squeeze_momentum_and_level.xts <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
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
		squeeze_momentum_and_level.default(
			x = x,
			formula = formula,
			bbPeriod = bbPeriod,
			deviations = deviations,
			kcPeriod = kcPeriod,
			wideFactor = wideFactor,
			normalFactor = normalFactor,
			narrowFactor = narrowFactor,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SQZMOM_lookback <- squeezeMomentumAndLevel_lookback <- squeeze_momentum_and_level_lookback <- function(
	x,
	formula,
	bbPeriod = 20,
	deviations = 2,
	kcPeriod = 20,
	wideFactor = 2,
	normalFactor = 1.5,
	narrowFactor = 1,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SQZMOM_lookback,
		as.integer(bbPeriod),
		as.double(deviations),
		as.integer(kcPeriod),
		as.double(wideFactor),
		as.double(normalFactor),
		as.double(narrowFactor)
	)
}
