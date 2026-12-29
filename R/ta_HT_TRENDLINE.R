#' @export
#' @family Overlap Studies
#'
#' @title Hilbert Transform - Instantaneous Trendline
#' @templateVar .title Hilbert Transform - Instantaneous Trendline
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun trendline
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
#'
#' @template returns
trendline <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("trendline")
}

#' @export
#' @usage NULL
#' @rdname trendline
#'
#' @aliases trendline
HT_TRENDLINE <- trendline

#' @usage NULL
#' @aliases trendline
#'
#' @export
trendline.default <- function(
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
		C_impl_ta_HT_TRENDLINE,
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
#' @aliases trendline
#'
#' @export
trendline.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		trendline.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trendline
#'
#' @export
trendline.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		trendline.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trendline
#'
#' @export
trendline.xts <- function(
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
		trendline.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
HT_TRENDLINE_lookback <- trendline_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HT_TRENDLINE_lookback
	)
}

#' @usage NULL
#' @aliases trendline
#'
#' @export
trendline.numeric <- function(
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
		C_impl_ta_HT_TRENDLINE,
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
