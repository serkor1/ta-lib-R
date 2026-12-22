#' @export
#' @family Overlap Studies
#'
#' @title Keltner Channels
#' @templateVar .title Keltner Channels
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun keltner_channels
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
#' @param atrPeriod ([integer]). Time period for the Average True Range. Defaults to `10`.
#' @param deviations ([double]). Multiplier applied to the Average True Range. Defaults to `2`.
#' @template returns
keltner_channels <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
	na.bridge = FALSE,
	...
) {
	UseMethod("keltner_channels")
}

#' @export
#' @usage NULL
#' @rdname keltner_channels
#'
#' @aliases keltner_channels
KC <- keltner_channels

#' @export
#' @usage NULL
#' @rdname keltner_channels
#'
#' @aliases keltner_channels
keltnerChannels <- keltner_channels

#' @usage NULL
#' @aliases keltner_channels
#'
#' @export
keltner_channels.default <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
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
		C_impl_ta_KC,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.integer(atrPeriod),
		as.double(deviations),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases keltner_channels
#'
#' @export
keltner_channels.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		keltner_channels.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			atrPeriod = atrPeriod,
			deviations = deviations,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases keltner_channels
#'
#' @export
keltner_channels.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		keltner_channels.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			atrPeriod = atrPeriod,
			deviations = deviations,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases keltner_channels
#'
#' @export
keltner_channels.xts <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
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
		keltner_channels.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			atrPeriod = atrPeriod,
			deviations = deviations,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
KC_lookback <- keltnerChannels_lookback <- keltner_channels_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	atrPeriod = 10,
	deviations = 2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KC_lookback,
		as.integer(timePeriod),
		as.integer(atrPeriod),
		as.double(deviations)
	)
}
