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
	formula,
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
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases williams_accumulation_distribution
#'
#' @export
williams_accumulation_distribution.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		williams_accumulation_distribution.default(
			x = x,
			formula = formula,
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
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		williams_accumulation_distribution.default(
			x = x,
			formula = formula,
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
		williams_accumulation_distribution.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
WAD_lookback <- williamsAccumulationDistribution_lookback <- williams_accumulation_distribution_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_WAD_lookback
	)
}
