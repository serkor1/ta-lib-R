#' @export
#' @family Momentum Indicators
#'
#' @title Fisher Transform
#' @templateVar .title Fisher Transform
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun fisher_transform
#' @templateVar .family Momentum Indicators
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
#'
#' @template returns
fisher_transform <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("fisher_transform")
}

#' @export
#' @usage NULL
#' @rdname fisher_transform
#'
#' @aliases fisher_transform
FISHER <- fisher_transform

#' @export
#' @usage NULL
#' @rdname fisher_transform
#'
#' @aliases fisher_transform
fisherTransform <- fisher_transform

#' @usage NULL
#' @aliases fisher_transform
#'
#' @export
fisher_transform.default <- function(
	x,
	formula,
	timePeriod = 10,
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
		C_impl_ta_FISHER,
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
#' @aliases fisher_transform
#'
#' @export
fisher_transform.data.frame <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		fisher_transform.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fisher_transform
#'
#' @export
fisher_transform.matrix <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		fisher_transform.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fisher_transform
#'
#' @export
fisher_transform.xts <- function(
	x,
	formula,
	timePeriod = 10,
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
		fisher_transform.default(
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
FISHER_lookback <- fisherTransform_lookback <- fisher_transform_lookback <- function(
	x,
	formula,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FISHER_lookback,
		as.integer(timePeriod)
	)
}
