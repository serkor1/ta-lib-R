#' @export
#' @family Cycle Indicators
#'
#' @title Hilbert Transform - Dominant Cycle Phase
#' @templateVar .title Hilbert Transform - Dominant Cycle Phase
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun dominant_cycle_phase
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
dominant_cycle_phase <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("dominant_cycle_phase")
}

#' @export
#' @usage NULL
#' @rdname dominant_cycle_phase
#'
#' @aliases dominant_cycle_phase
HT_DCPHASE <- dominant_cycle_phase

#' @export
#' @usage NULL
#' @rdname dominant_cycle_phase
#'
#' @aliases dominant_cycle_phase
dominantCyclePhase <- dominant_cycle_phase

#' @usage NULL
#' @aliases dominant_cycle_phase
#'
#' @export
dominant_cycle_phase.default <- function(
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
		C_impl_ta_HT_DCPHASE,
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
#' @aliases dominant_cycle_phase
#'
#' @export
dominant_cycle_phase.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		dominant_cycle_phase.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases dominant_cycle_phase
#'
#' @export
dominant_cycle_phase.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		dominant_cycle_phase.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases dominant_cycle_phase
#'
#' @export
dominant_cycle_phase.xts <- function(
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
		dominant_cycle_phase.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HT_DCPHASE_lookback <- dominantCyclePhase_lookback <- dominant_cycle_phase_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HT_DCPHASE_lookback
	)
}

#' @usage NULL
#' @aliases dominant_cycle_phase
#'
#' @export
dominant_cycle_phase.numeric <- function(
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
		C_impl_ta_HT_DCPHASE,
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
