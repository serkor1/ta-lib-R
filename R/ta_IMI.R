#' @export
#' @family Momentum Indicators
#'
#' @title Intraday Momentum Index
#' @templateVar .title Intraday Momentum Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun intraday_movement_index
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~open + close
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
intraday_movement_index <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("intraday_movement_index")
}

#' @export
#' @usage NULL
#' @rdname intraday_movement_index
#'
#' @aliases intraday_movement_index
IMI <- intraday_movement_index

#' @export
#' @usage NULL
#' @rdname intraday_movement_index
#'
#' @aliases intraday_movement_index
intradayMovementIndex <- intraday_movement_index

#' @usage NULL
#' @aliases intraday_movement_index
#'
#' @export
intraday_movement_index.default <- function(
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
		formula.default = ~ open + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_IMI,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases intraday_movement_index
#'
#' @export
intraday_movement_index.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		intraday_movement_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases intraday_movement_index
#'
#' @export
intraday_movement_index.matrix <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		intraday_movement_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases intraday_movement_index
#'
#' @export
intraday_movement_index.xts <- function(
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
		intraday_movement_index.default(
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
IMI_lookback <- intradayMovementIndex_lookback <- intraday_movement_index_lookback <- function(
	x,
	formula,
	timePeriod = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_IMI_lookback,
		as.integer(timePeriod)
	)
}
