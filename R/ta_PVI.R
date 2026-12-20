#' @export
#' @family Volume Indicators
#'
#' @title Positive Volume Index
#' @templateVar .title Positive Volume Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun positive_volume_index
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~close + volume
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
positive_volume_index <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("positive_volume_index")
}

#' @export
#' @usage NULL
#' @rdname positive_volume_index
#'
#' @aliases positive_volume_index
PVI <- positive_volume_index

#' @export
#' @usage NULL
#' @rdname positive_volume_index
#'
#' @aliases positive_volume_index
positiveVolumeIndex <- positive_volume_index

#' @usage NULL
#' @aliases positive_volume_index
#'
#' @export
positive_volume_index.default <- function(
	x,
	cols,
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
		formula.default = ~ close + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_PVI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases positive_volume_index
#'
#' @export
positive_volume_index.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		positive_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases positive_volume_index
#'
#' @export
positive_volume_index.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		positive_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases positive_volume_index
#'
#' @export
positive_volume_index.xts <- function(
	x,
	cols,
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
		positive_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
PVI_lookback <- positiveVolumeIndex_lookback <- positive_volume_index_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PVI_lookback
	)
}
