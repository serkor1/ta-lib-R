#' @export
#' @family Momentum Indicators
#'
#' @title Internal Bar Strength
#' @templateVar .title Internal Bar Strength
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun internal_bar_strength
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
internal_bar_strength <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("internal_bar_strength")
}

#' @export
#' @usage NULL
#' @rdname internal_bar_strength
#'
#' @aliases internal_bar_strength
IBS <- internal_bar_strength

#' @export
#' @usage NULL
#' @rdname internal_bar_strength
#'
#' @aliases internal_bar_strength
internalBarStrength <- internal_bar_strength

#' @usage NULL
#' @aliases internal_bar_strength
#'
#' @export
internal_bar_strength.default <- function(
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
		C_impl_ta_IBS,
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
#' @aliases internal_bar_strength
#'
#' @export
internal_bar_strength.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		internal_bar_strength.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases internal_bar_strength
#'
#' @export
internal_bar_strength.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		internal_bar_strength.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases internal_bar_strength
#'
#' @export
internal_bar_strength.xts <- function(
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
		internal_bar_strength.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
IBS_lookback <- internalBarStrength_lookback <- internal_bar_strength_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_IBS_lookback
	)
}
