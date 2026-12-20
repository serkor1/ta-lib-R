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
	cols,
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
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.data.frame <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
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
	cols,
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
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		as.double(x),
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}
