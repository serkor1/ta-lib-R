#' @export
#' @family Momentum Indicators
#'
#' @title Choppiness Index (True Range Box)
#' @templateVar .title Choppiness Index (True Range Box)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun choppiness_index_true_range_box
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
choppiness_index_true_range_box <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("choppiness_index_true_range_box")
}

#' @export
#' @usage NULL
#' @rdname choppiness_index_true_range_box
#'
#' @aliases choppiness_index_true_range_box
CHOPTR <- choppiness_index_true_range_box

#' @export
#' @usage NULL
#' @rdname choppiness_index_true_range_box
#'
#' @aliases choppiness_index_true_range_box
choppinessIndexTrueRangeBox <- choppiness_index_true_range_box

#' @usage NULL
#' @aliases choppiness_index_true_range_box
#'
#' @export
choppiness_index_true_range_box.default <- function(
	x,
	formula,
	timePeriod = 14,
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
		C_impl_ta_CHOPTR,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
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
#' @aliases choppiness_index_true_range_box
#'
#' @export
choppiness_index_true_range_box.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		choppiness_index_true_range_box.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases choppiness_index_true_range_box
#'
#' @export
choppiness_index_true_range_box.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		choppiness_index_true_range_box.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases choppiness_index_true_range_box
#'
#' @export
choppiness_index_true_range_box.xts <- function(
	x,
	formula,
	timePeriod = 14,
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
		choppiness_index_true_range_box.default(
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
CHOPTR_lookback <- choppinessIndexTrueRangeBox_lookback <- choppiness_index_true_range_box_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CHOPTR_lookback,
		as.integer(timePeriod)
	)
}
