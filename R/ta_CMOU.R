#' @export
#' @family Momentum Indicators
#'
#' @title Chande Momentum Oscillator (Unsmoothed)
#' @templateVar .title Chande Momentum Oscillator (Unsmoothed)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun unsmoothed_chande_momentum_oscillator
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
unsmoothed_chande_momentum_oscillator <- function(
	x,
	cols,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("unsmoothed_chande_momentum_oscillator")
}

#' @export
#' @usage NULL
#' @rdname unsmoothed_chande_momentum_oscillator
#'
#' @aliases unsmoothed_chande_momentum_oscillator
CMOU <- unsmoothed_chande_momentum_oscillator

#' @export
#' @usage NULL
#' @rdname unsmoothed_chande_momentum_oscillator
#'
#' @aliases unsmoothed_chande_momentum_oscillator
unsmoothedChandeMomentumOscillator <- unsmoothed_chande_momentum_oscillator

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.default <- function(
	x,
	cols,
	timePeriod = 14,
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
		C_impl_ta_CMOU,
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
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.data.frame <- function(
	x,
	cols,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		unsmoothed_chande_momentum_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.matrix <- function(
	x,
	cols,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		unsmoothed_chande_momentum_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.xts <- function(
	x,
	cols,
	timePeriod = 14,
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
		unsmoothed_chande_momentum_oscillator.default(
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
CMOU_lookback <- unsmoothedChandeMomentumOscillator_lookback <- unsmoothed_chande_momentum_oscillator_lookback <- function(
	x,
	cols,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CMOU_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases unsmoothed_chande_momentum_oscillator
#'
#' @export
unsmoothed_chande_momentum_oscillator.numeric <- function(
	x,
	cols,
	timePeriod = 14,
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
		C_impl_ta_CMOU,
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
