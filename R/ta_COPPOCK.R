#' @export
#' @family Momentum Indicators
#'
#' @title Coppock Curve
#' @templateVar .title Coppock Curve
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun coppock_curve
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
#' @param wmaPeriod ([integer]). Smoothing period for the ROC sum. Defaults to `10`.
#' @param roc1Period ([integer]). Short rate-of-change period. Defaults to `11`.
#' @param roc2Period ([integer]). Long rate-of-change period. Defaults to `14`.
#' @template returns
coppock_curve <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("coppock_curve")
}

#' @export
#' @usage NULL
#' @rdname coppock_curve
#'
#' @aliases coppock_curve
COPPOCK <- coppock_curve

#' @export
#' @usage NULL
#' @rdname coppock_curve
#'
#' @aliases coppock_curve
coppockCurve <- coppock_curve

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.default <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
		C_impl_ta_COPPOCK,
		constructed_series[[1]],
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.data.frame <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		coppock_curve.default(
			x = x,
			formula = formula,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.matrix <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		coppock_curve.default(
			x = x,
			formula = formula,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.xts <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
		coppock_curve.default(
			x = x,
			formula = formula,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
COPPOCK_lookback <- coppockCurve_lookback <- coppock_curve_lookback <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_COPPOCK_lookback,
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.numeric <- function(
	x,
	formula,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
		C_impl_ta_COPPOCK,
		as.double(x),
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period),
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
