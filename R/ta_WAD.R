#' @export
#' @family Momentum Indicators
#'
#' @title Williams' Accumulation/Distribution
#' @templateVar .title Williams' Accumulation/Distribution
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun williams_accumulation_distribution
#' @templateVar .family Momentum Indicators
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
williams_accumulation_distribution <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("williams_accumulation_distribution")
}

#' @export
#' @usage NULL
#' @rdname williams_accumulation_distribution
#'
#' @aliases williams_accumulation_distribution
WAD <- williams_accumulation_distribution

#' @export
#' @usage NULL
#' @rdname williams_accumulation_distribution
#'
#' @aliases williams_accumulation_distribution
williamsAccumulationDistribution <- williams_accumulation_distribution

#' @usage NULL
#' @aliases williams_accumulation_distribution
#'
#' @export
williams_accumulation_distribution.default <- function(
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
		formula.default = ~ high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_WAD,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases williams_accumulation_distribution
#'
#' @export
williams_accumulation_distribution.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		williams_accumulation_distribution.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_accumulation_distribution
#'
#' @export
williams_accumulation_distribution.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		williams_accumulation_distribution.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_accumulation_distribution
#'
#' @export
williams_accumulation_distribution.xts <- function(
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
		williams_accumulation_distribution.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
WAD_lookback <- williamsAccumulationDistribution_lookback <- williams_accumulation_distribution_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_WAD_lookback
	)
}
