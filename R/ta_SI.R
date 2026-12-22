#' @export
#' @family Momentum Indicators
#'
#' @title Wilder Swing Index
#' @templateVar .title Wilder Swing Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun wilder_swing_index
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~open + high + low + close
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
#' @param limitMove ([double]). Largest one-bar price move the index is scaled against, in price units. Defaults to `3`.
#' @template returns
wilder_swing_index <- function(
	x,
	formula,
	limitMove = 3,
	na.bridge = FALSE,
	...
) {
	UseMethod("wilder_swing_index")
}

#' @export
#' @usage NULL
#' @rdname wilder_swing_index
#'
#' @aliases wilder_swing_index
SI <- wilder_swing_index

#' @export
#' @usage NULL
#' @rdname wilder_swing_index
#'
#' @aliases wilder_swing_index
wilderSwingIndex <- wilder_swing_index

#' @usage NULL
#' @aliases wilder_swing_index
#'
#' @export
wilder_swing_index.default <- function(
	x,
	formula,
	limitMove = 3,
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
		formula.default = ~ open + high + low + close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_SI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.double(limitMove),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases wilder_swing_index
#'
#' @export
wilder_swing_index.data.frame <- function(
	x,
	formula,
	limitMove = 3,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		wilder_swing_index.default(
			x = x,
			formula = formula,
			limitMove = limitMove,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wilder_swing_index
#'
#' @export
wilder_swing_index.matrix <- function(
	x,
	formula,
	limitMove = 3,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		wilder_swing_index.default(
			x = x,
			formula = formula,
			limitMove = limitMove,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wilder_swing_index
#'
#' @export
wilder_swing_index.xts <- function(
	x,
	formula,
	limitMove = 3,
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
		wilder_swing_index.default(
			x = x,
			formula = formula,
			limitMove = limitMove,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SI_lookback <- wilderSwingIndex_lookback <- wilder_swing_index_lookback <- function(
	x,
	formula,
	limitMove = 3,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SI_lookback,
		as.double(limitMove)
	)
}
