#' @export
#' @family Momentum Indicators
#'
#' @title Connors Relative Strength Index
#' @templateVar .title Connors Relative Strength Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun connors_relative_strength_index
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
#' @param streakPeriod ([integer]). Time period of the RSI of the up/down streak. Defaults to `2`.
#' @param rankPeriod ([integer]). Number of previous one-bar returns the current one is ranked against. Defaults to `100`.
#' @template returns
connors_relative_strength_index <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	UseMethod("connors_relative_strength_index")
}

#' @export
#' @usage NULL
#' @rdname connors_relative_strength_index
#'
#' @aliases connors_relative_strength_index
CRSI <- connors_relative_strength_index

#' @export
#' @usage NULL
#' @rdname connors_relative_strength_index
#'
#' @aliases connors_relative_strength_index
connorsRelativeStrengthIndex <- connors_relative_strength_index

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.default <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.data.frame <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		connors_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.matrix <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		connors_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.xts <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		connors_relative_strength_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CRSI_lookback <- connorsRelativeStrengthIndex_lookback <- connors_relative_strength_index_lookback <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CRSI_lookback,
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.numeric <- function(
	x,
	formula,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		as.double(x),
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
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
