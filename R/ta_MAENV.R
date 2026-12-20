#' @export
#' @family Overlap Studies
#'
#' @title Moving Average Envelope
#' @templateVar .title Moving Average Envelope
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun moving_average_envelope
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
#' @param percentUp ([double]). Percent of the moving average added to form the upper band. Defaults to `10`.
#' @param percentDown ([double]). Percent of the moving average subtracted to form the lower band. Defaults to `10`.
#' @param maType ([integer]). Type of Moving Average. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
moving_average_envelope <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("moving_average_envelope")
}

#' @export
#' @usage NULL
#' @rdname moving_average_envelope
#'
#' @aliases moving_average_envelope
MAENV <- moving_average_envelope

#' @export
#' @usage NULL
#' @rdname moving_average_envelope
#'
#' @aliases moving_average_envelope
movingAverageEnvelope <- moving_average_envelope

#' @usage NULL
#' @aliases moving_average_envelope
#'
#' @export
moving_average_envelope.default <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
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
		C_impl_ta_MAENV,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(percentUp),
		as.double(percentDown),
		as.maType(maType),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases moving_average_envelope
#'
#' @export
moving_average_envelope.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		moving_average_envelope.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			percentUp = percentUp,
			percentDown = percentDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases moving_average_envelope
#'
#' @export
moving_average_envelope.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		moving_average_envelope.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			percentUp = percentUp,
			percentDown = percentDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases moving_average_envelope
#'
#' @export
moving_average_envelope.xts <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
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
		moving_average_envelope.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			percentUp = percentUp,
			percentDown = percentDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MAENV_lookback <- movingAverageEnvelope_lookback <- moving_average_envelope_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MAENV_lookback,
		as.integer(timePeriod),
		as.double(percentUp),
		as.double(percentDown),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases moving_average_envelope
#'
#' @export
moving_average_envelope.numeric <- function(
	x,
	cols,
	timePeriod = 20,
	percentUp = 10,
	percentDown = 10,
	maType = 0,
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
		C_impl_ta_MAENV,
		as.double(x),
		as.integer(timePeriod),
		as.double(percentUp),
		as.double(percentDown),
		as.maType(maType),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}
