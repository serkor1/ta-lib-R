#' @export
#' @family Momentum Indicators
#'
#' @title Average Directional Movement Index Rating
#' @templateVar .title Average Directional Movement Index Rating
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun average_directional_movement_index_rating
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
average_directional_movement_index_rating <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("average_directional_movement_index_rating")
}

#' @export
#' @usage NULL
#' @rdname average_directional_movement_index_rating
#'
#' @aliases average_directional_movement_index_rating
ADXR <- average_directional_movement_index_rating

#' @export
#' @usage NULL
#' @rdname average_directional_movement_index_rating
#'
#' @aliases average_directional_movement_index_rating
averageDirectionalMovementIndexRating <- average_directional_movement_index_rating

#' @usage NULL
#' @aliases average_directional_movement_index_rating
#'
#' @export
average_directional_movement_index_rating.default <- function(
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
		C_impl_ta_ADXR,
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
#' @aliases average_directional_movement_index_rating
#'
#' @export
average_directional_movement_index_rating.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		average_directional_movement_index_rating.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases average_directional_movement_index_rating
#'
#' @export
average_directional_movement_index_rating.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		average_directional_movement_index_rating.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases average_directional_movement_index_rating
#'
#' @export
average_directional_movement_index_rating.xts <- function(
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
		average_directional_movement_index_rating.default(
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
ADXR_lookback <- averageDirectionalMovementIndexRating_lookback <- average_directional_movement_index_rating_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ADXR_lookback,
		as.integer(timePeriod)
	)
}
