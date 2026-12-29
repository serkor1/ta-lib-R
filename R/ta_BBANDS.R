#' @export
#' @family Overlap Studies
#'
#' @title Bollinger Bands
#' @templateVar .title Bollinger Bands
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun bollinger_bands
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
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
#' @param deviationsUp ([double]). Deviation multiplier for upper band. Defaults to `2`.
#' @param deviationsDown ([double]). Deviation multiplier for lower band. Defaults to `2`.
#' @param maType ([integer]). Type of Moving Average. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
bollinger_bands <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("bollinger_bands")
}

#' @export
#' @usage NULL
#' @rdname bollinger_bands
#'
#' @aliases bollinger_bands
BBANDS <- bollinger_bands

#' @export
#' @usage NULL
#' @rdname bollinger_bands
#'
#' @aliases bollinger_bands
bollingerBands <- bollinger_bands

#' @usage NULL
#' @aliases bollinger_bands
#'
#' @export
bollinger_bands.default <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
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
		formula.default = ~close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_BBANDS,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases bollinger_bands
#'
#' @export
bollinger_bands.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		bollinger_bands.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases bollinger_bands
#'
#' @export
bollinger_bands.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		bollinger_bands.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases bollinger_bands
#'
#' @export
bollinger_bands.xts <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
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
		bollinger_bands.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
BBANDS_lookback <- bollingerBands_lookback <- bollinger_bands_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_BBANDS_lookback,
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases bollinger_bands
#'
#' @export
bollinger_bands.numeric <- function(
	x,
	formula,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	## warn if 'formula' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(formula)) {
		warning("'formula' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## calculate the indicator
	## with bare call to avoid
	## additional copies on univariate
	## output (was as.matrix before)
	x <- .Call(
		C_impl_ta_BBANDS,
		as.double(x),
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (length(x) == 1L) {
		lookback <- attr(x, "lookback")
		x <- x[[1L]]
		attr(x, "lookback") <- lookback
		return(x)
	}

	x
}
