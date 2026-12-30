#' @export
#' @family Momentum Indicators
#'
#' @title Ehlers Laguerre RSI
#' @templateVar .title Ehlers Laguerre RSI
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ehlers_laguerre_relative_strength_index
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
#' @param gamma ([double]). Damping factor. Defaults to `0.5`.
#' @template returns
ehlers_laguerre_relative_strength_index <- function(
	x,
	formula,
	gamma = 0.5,
	na.bridge = FALSE,
	...
) {
	UseMethod("ehlers_laguerre_relative_strength_index")
}

#' @export
#' @usage NULL
#' @rdname ehlers_laguerre_relative_strength_index
#'
#' @aliases ehlers_laguerre_relative_strength_index
LRSI <- ehlers_laguerre_relative_strength_index

#' @export
#' @usage NULL
#' @rdname ehlers_laguerre_relative_strength_index
#'
#' @aliases ehlers_laguerre_relative_strength_index
ehlersLaguerreRelativeStrengthIndex <- ehlers_laguerre_relative_strength_index

#' @usage NULL
#' @aliases ehlers_laguerre_relative_strength_index
#'
#' @export
ehlers_laguerre_relative_strength_index.default <- function(
	x,
	formula,
	gamma = 0.5,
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
		C_impl_ta_LRSI,
		constructed_series[[1]],
		as.double(gamma),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases ehlers_laguerre_relative_strength_index
#'
#' @export
ehlers_laguerre_relative_strength_index.data.frame <- function(
	x,
	formula,
	gamma = 0.5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ehlers_laguerre_relative_strength_index.default(
			x = x,
			formula = formula,
			gamma = gamma,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_laguerre_relative_strength_index
#'
#' @export
ehlers_laguerre_relative_strength_index.matrix <- function(
	x,
	formula,
	gamma = 0.5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ehlers_laguerre_relative_strength_index.default(
			x = x,
			formula = formula,
			gamma = gamma,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_laguerre_relative_strength_index
#'
#' @export
ehlers_laguerre_relative_strength_index.xts <- function(
	x,
	formula,
	gamma = 0.5,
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
		ehlers_laguerre_relative_strength_index.default(
			x = x,
			formula = formula,
			gamma = gamma,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
LRSI_lookback <- ehlersLaguerreRelativeStrengthIndex_lookback <- ehlers_laguerre_relative_strength_index_lookback <- function(
	x,
	formula,
	gamma = 0.5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_LRSI_lookback,
		as.double(gamma)
	)
}

#' @usage NULL
#' @aliases ehlers_laguerre_relative_strength_index
#'
#' @export
ehlers_laguerre_relative_strength_index.numeric <- function(
	x,
	formula,
	gamma = 0.5,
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
		C_impl_ta_LRSI,
		as.double(x),
		as.double(gamma),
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
