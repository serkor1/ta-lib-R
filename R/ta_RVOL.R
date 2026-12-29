#' @export
#' @family Volume Indicators
#'
#' @title Relative Volume
#' @templateVar .title Relative Volume
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun relative_volume
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~volume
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
relative_volume <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("relative_volume")
}

#' @export
#' @usage NULL
#' @rdname relative_volume
#'
#' @aliases relative_volume
RVOL <- relative_volume

#' @export
#' @usage NULL
#' @rdname relative_volume
#'
#' @aliases relative_volume
relativeVolume <- relative_volume

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.default <- function(
	x,
	formula,
	timePeriod = 20,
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
		formula.default = ~volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_RVOL,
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
#' @aliases relative_volume
#'
#' @export
relative_volume.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volume.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volume.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.xts <- function(
	x,
	formula,
	timePeriod = 20,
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
		relative_volume.default(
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
RVOL_lookback <- relativeVolume_lookback <- relative_volume_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RVOL_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.numeric <- function(
	x,
	formula,
	timePeriod = 20,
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
		C_impl_ta_RVOL,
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
