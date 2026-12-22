#' @export
#' @family Pattern Recognition
#'
#' @title Upside Gap Two Crows
#' @templateVar .title Upside Gap Two Crows
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun upside_gap_2_crows
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @description
#' \[DESCRIPTION OF THE INDICATOR\]
#'
#' @section Formula:
#' \[DESCRIPTION OF THE FORMULA\]
#'
#'
#' @template description
#' @template candlestick
upside_gap_2_crows <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("upside_gap_2_crows")
}

#' @export
#' @usage NULL
#' @rdname upside_gap_2_crows
#'
#' @aliases upside_gap_2_crows
CDLUPSIDEGAP2CROWS <- upside_gap_2_crows

#' @export
#' @usage NULL
#' @rdname upside_gap_2_crows
#'
#' @aliases upside_gap_2_crows
upsideGap2Crows <- upside_gap_2_crows

#' @usage NULL
#' @aliases upside_gap_2_crows
#'
#' @export
upside_gap_2_crows.default <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	## get candlestick pattern
	## options
	##
	## NOTE: this adds an overhead
	##       of ~60% (from 50 microseconds to 80 microseconds) it needs to be set outside of the function without bloating the number of functions
	candlestick_setting()

	## get normalization option
	normalize <- as.logical(
		getOption("talib.normalize", TRUE)
	)

	## validate 'formula'-argument
	## if explicitly passed
	if (!missing(formula)) {
		assert_formula(formula)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~ open + high + low + close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CDLUPSIDEGAP2CROWS,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "UpsideGap2Crows"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases upside_gap_2_crows
#'
#' @export
upside_gap_2_crows.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		upside_gap_2_crows.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases upside_gap_2_crows
#'
#' @export
upside_gap_2_crows.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		upside_gap_2_crows.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases upside_gap_2_crows
#'
#' @export
upside_gap_2_crows.xts <- function(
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
		upside_gap_2_crows.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLUPSIDEGAP2CROWS_lookback <- upsideGap2Crows_lookback <- upside_gap_2_crows_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLUPSIDEGAP2CROWS_lookback
	)
}
