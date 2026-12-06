#' @export
#' @family Overlap Studies
#'
#' @title Ehlers SuperSmoother Filter
#' @templateVar .title Ehlers SuperSmoother Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ehlers_supersmoother_filter
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
ehlers_supersmoother_filter <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("ehlers_supersmoother_filter")
}

#' @export
#' @usage NULL
#' @rdname ehlers_supersmoother_filter
#'
#' @aliases ehlers_supersmoother_filter
SSF <- ehlers_supersmoother_filter

#' @export
#' @usage NULL
#' @rdname ehlers_supersmoother_filter
#'
#' @aliases ehlers_supersmoother_filter
ehlersSupersmootherFilter <- ehlers_supersmoother_filter

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.default <- function(
	x,
	cols,
	timePeriod = 10,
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
		C_impl_ta_SSF,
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
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ehlers_supersmoother_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ehlers_supersmoother_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.xts <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		ehlers_supersmoother_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
SSF_lookback <- ehlersSupersmootherFilter_lookback <- ehlers_supersmoother_filter_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SSF_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.numeric <- function(
	x,
	cols,
	timePeriod = 10,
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
		C_impl_ta_SSF,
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
