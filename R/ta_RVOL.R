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
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
relative_volume <- function(
	x,
	cols,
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
	cols,
	timePeriod = 20,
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
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volume.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volume.default(
			x = x,
			cols = cols,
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
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		relative_volume.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
RVOL_lookback <- relativeVolume_lookback <- relative_volume_lookback <- function(
	x,
	cols,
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
	cols,
	timePeriod = 20,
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

	## strip talib-produced leading NAs
	lookback <- attr(x, "lookback", exact = TRUE)
	lead <- if (is.null(lookback)) 0L else as.integer(lookback)

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_RVOL,
		as.double(x),
		as.integer(timePeriod),
		as.integer(lead),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}
