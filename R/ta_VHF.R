#' @export
#' @family Momentum Indicators
#'
#' @title Vertical Horizontal Filter
#' @templateVar .title Vertical Horizontal Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun vertical_horizontal_filter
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
vertical_horizontal_filter <- function(
	x,
	cols,
	timePeriod = 28,
	na.bridge = FALSE,
	...
) {
	UseMethod("vertical_horizontal_filter")
}

#' @export
#' @usage NULL
#' @rdname vertical_horizontal_filter
#'
#' @aliases vertical_horizontal_filter
VHF <- vertical_horizontal_filter

#' @export
#' @usage NULL
#' @rdname vertical_horizontal_filter
#'
#' @aliases vertical_horizontal_filter
verticalHorizontalFilter <- vertical_horizontal_filter

#' @usage NULL
#' @aliases vertical_horizontal_filter
#'
#' @export
vertical_horizontal_filter.default <- function(
	x,
	cols,
	timePeriod = 28,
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
		C_impl_ta_VHF,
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
#' @aliases vertical_horizontal_filter
#'
#' @export
vertical_horizontal_filter.data.frame <- function(
	x,
	cols,
	timePeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		vertical_horizontal_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases vertical_horizontal_filter
#'
#' @export
vertical_horizontal_filter.matrix <- function(
	x,
	cols,
	timePeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		vertical_horizontal_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases vertical_horizontal_filter
#'
#' @export
vertical_horizontal_filter.xts <- function(
	x,
	cols,
	timePeriod = 28,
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
		vertical_horizontal_filter.default(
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
VHF_lookback <- verticalHorizontalFilter_lookback <- vertical_horizontal_filter_lookback <- function(
	x,
	cols,
	timePeriod = 28,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_VHF_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases vertical_horizontal_filter
#'
#' @export
vertical_horizontal_filter.numeric <- function(
	x,
	cols,
	timePeriod = 28,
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
		C_impl_ta_VHF,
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
