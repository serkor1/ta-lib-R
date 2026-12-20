#' @export
#' @family Overlap Studies
#'
#' @title Acceleration Bands
#' @templateVar .title Acceleration Bands
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun acceleration_bands
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~high + low + close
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
acceleration_bands <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("acceleration_bands")
}

#' @export
#' @usage NULL
#' @rdname acceleration_bands
#'
#' @aliases acceleration_bands
ACCBANDS <- acceleration_bands

#' @export
#' @usage NULL
#' @rdname acceleration_bands
#'
#' @aliases acceleration_bands
accelerationBands <- acceleration_bands

#' @usage NULL
#' @aliases acceleration_bands
#'
#' @export
acceleration_bands.default <- function(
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
		formula.default = ~ high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_ACCBANDS,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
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
#' @aliases acceleration_bands
#'
#' @export
acceleration_bands.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		acceleration_bands.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases acceleration_bands
#'
#' @export
acceleration_bands.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		acceleration_bands.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases acceleration_bands
#'
#' @export
acceleration_bands.xts <- function(
	x,
	cols,
	timePeriod = 20,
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
		acceleration_bands.default(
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
ACCBANDS_lookback <- accelerationBands_lookback <- acceleration_bands_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ACCBANDS_lookback,
		as.integer(timePeriod)
	)
}
