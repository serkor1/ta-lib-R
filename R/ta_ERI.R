#' @export
#' @family Momentum Indicators
#'
#' @title Elder Ray Index (Bull Power / Bear Power)
#' @templateVar .title Elder Ray Index (Bull Power / Bear Power)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun elder_ray_index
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
elder_ray_index <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("elder_ray_index")
}

#' @export
#' @usage NULL
#' @rdname elder_ray_index
#'
#' @aliases elder_ray_index
ERI <- elder_ray_index

#' @export
#' @usage NULL
#' @rdname elder_ray_index
#'
#' @aliases elder_ray_index
elderRayIndex <- elder_ray_index

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.default <- function(
	x,
	formula,
	timePeriod = 13,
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
		C_impl_ta_ERI,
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
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.data.frame <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		elder_ray_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.matrix <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		elder_ray_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.xts <- function(
	x,
	formula,
	timePeriod = 13,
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
		elder_ray_index.default(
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
ERI_lookback <- elderRayIndex_lookback <- elder_ray_index_lookback <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ERI_lookback,
		as.integer(timePeriod)
	)
}
