#' @export
#' @family Volatility Indicators
#'
#' @title Mass Index
#' @templateVar .title Mass Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun mass_index
#' @templateVar .family Volatility Indicators
#' @templateVar .formula ~high + low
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
#' @param fastPeriod ([integer]). Period of both exponential averages of the high-low range. Defaults to `9`.
#' @param slowPeriod ([integer]). Number of bars the ratio is summed over. Defaults to `25`.
#' @template returns
mass_index <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	UseMethod("mass_index")
}

#' @export
#' @usage NULL
#' @rdname mass_index
#'
#' @aliases mass_index
MASSI <- mass_index

#' @export
#' @usage NULL
#' @rdname mass_index
#'
#' @aliases mass_index
massIndex <- mass_index

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.default <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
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
		formula.default = ~ high + low,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MASSI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.data.frame <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		mass_index.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.matrix <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		mass_index.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.xts <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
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
		mass_index.default(
			x = x,
			formula = formula,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
MASSI_lookback <- massIndex_lookback <- mass_index_lookback <- function(
	x,
	formula,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MASSI_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod)
	)
}
