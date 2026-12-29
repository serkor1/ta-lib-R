#' @export
#' @family Cycle Indicators
#'
#' @title Hilbert Transform - SineWave
#' @templateVar .title Hilbert Transform - SineWave
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun sine_wave
#' @templateVar .family Cycle Indicators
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
sine_wave <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("sine_wave")
}

#' @export
#' @usage NULL
#' @rdname sine_wave
#'
#' @aliases sine_wave
HT_SINE <- sine_wave

#' @export
#' @usage NULL
#' @rdname sine_wave
#'
#' @aliases sine_wave
sineWave <- sine_wave

#' @usage NULL
#' @aliases sine_wave
#'
#' @export
sine_wave.default <- function(
	x,
	formula,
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
		C_impl_ta_HT_SINE,
		constructed_series[[1]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases sine_wave
#'
#' @export
sine_wave.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		sine_wave.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases sine_wave
#'
#' @export
sine_wave.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		sine_wave.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases sine_wave
#'
#' @export
sine_wave.xts <- function(
	x,
	formula,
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
		sine_wave.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HT_SINE_lookback <- sineWave_lookback <- sine_wave_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HT_SINE_lookback
	)
}

#' @usage NULL
#' @aliases sine_wave
#'
#' @export
sine_wave.numeric <- function(
	x,
	formula,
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
		C_impl_ta_HT_SINE,
		as.double(x),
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
