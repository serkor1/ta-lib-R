#' @export
#' @family Momentum Indicators
#'
#' @title Forecast Oscillator
#' @templateVar .title Forecast Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun forecast_oscillator
#' @templateVar .family Momentum Indicators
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
#'
#' @template returns
forecast_oscillator <- function(
	x,
	cols,
	timePeriod = 5,
	na.bridge = FALSE,
	...
) {
	UseMethod("forecast_oscillator")
}

#' @export
#' @usage NULL
#' @rdname forecast_oscillator
#'
#' @aliases forecast_oscillator
FOSC <- forecast_oscillator

#' @export
#' @usage NULL
#' @rdname forecast_oscillator
#'
#' @aliases forecast_oscillator
forecastOscillator <- forecast_oscillator

#' @usage NULL
#' @aliases forecast_oscillator
#'
#' @export
forecast_oscillator.default <- function(
	x,
	cols,
	timePeriod = 5,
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
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_FOSC,
		constructed_series[[1]],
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
#' @aliases forecast_oscillator
#'
#' @export
forecast_oscillator.data.frame <- function(
	x,
	cols,
	timePeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		forecast_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases forecast_oscillator
#'
#' @export
forecast_oscillator.matrix <- function(
	x,
	cols,
	timePeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		forecast_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases forecast_oscillator
#'
#' @export
forecast_oscillator.xts <- function(
	x,
	cols,
	timePeriod = 5,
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
		forecast_oscillator.default(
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
FOSC_lookback <- forecastOscillator_lookback <- forecast_oscillator_lookback <- function(
	x,
	cols,
	timePeriod = 5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FOSC_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases forecast_oscillator
#'
#' @export
forecast_oscillator.numeric <- function(
	x,
	cols,
	timePeriod = 5,
	na.bridge = FALSE,
	...
) {
	## warn if 'cols' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(cols)) {
		warning("'cols' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_FOSC,
		as.double(x),
		as.integer(timePeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}
