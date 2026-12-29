#' @export
#' @family Momentum Indicators
#'
#' @title Center of Gravity Oscillator
#' @templateVar .title Center of Gravity Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun center_of_gravity_oscillator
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
center_of_gravity_oscillator <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("center_of_gravity_oscillator")
}

#' @export
#' @usage NULL
#' @rdname center_of_gravity_oscillator
#'
#' @aliases center_of_gravity_oscillator
CG <- center_of_gravity_oscillator

#' @export
#' @usage NULL
#' @rdname center_of_gravity_oscillator
#'
#' @aliases center_of_gravity_oscillator
centerOfGravityOscillator <- center_of_gravity_oscillator

#' @usage NULL
#' @aliases center_of_gravity_oscillator
#'
#' @export
center_of_gravity_oscillator.default <- function(
	x,
	formula,
	timePeriod = 10,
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
		C_impl_ta_CG,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases center_of_gravity_oscillator
#'
#' @export
center_of_gravity_oscillator.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		center_of_gravity_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases center_of_gravity_oscillator
#'
#' @export
center_of_gravity_oscillator.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		center_of_gravity_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases center_of_gravity_oscillator
#'
#' @export
center_of_gravity_oscillator.xts <- function(
	x,
	formula,
	timePeriod = 10,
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
		center_of_gravity_oscillator.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CG_lookback <- centerOfGravityOscillator_lookback <- center_of_gravity_oscillator_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CG_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases center_of_gravity_oscillator
#'
#' @export
center_of_gravity_oscillator.numeric <- function(
	x,
	formula,
	timePeriod = 10,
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
		C_impl_ta_CG,
		as.double(x),
		as.integer(timePeriod),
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
