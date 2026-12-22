#' @export
#' @family Overlap Studies
#'
#' @title Zig Zag
#' @templateVar .title Zig Zag
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun zig_zag
#' @templateVar .family Overlap Studies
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
#' @param sensitivity ([double]). Minimum move away from the current extreme that reverses the leg, in percent. Defaults to `5`.
#' @param minimumTrendLength ([integer]). Minimum number of bars between two pivots. Defaults to `1`.
#' @template returns
zig_zag <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
	na.bridge = FALSE,
	...
) {
	UseMethod("zig_zag")
}

#' @export
#' @usage NULL
#' @rdname zig_zag
#'
#' @aliases zig_zag
ZIGZAG <- zig_zag

#' @export
#' @usage NULL
#' @rdname zig_zag
#'
#' @aliases zig_zag
zigZag <- zig_zag

#' @usage NULL
#' @aliases zig_zag
#'
#' @export
zig_zag.default <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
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
		C_impl_ta_ZIGZAG,
		constructed_series[[1]],
		constructed_series[[2]],
		as.double(sensitivity),
		as.integer(minimumTrendLength),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases zig_zag
#'
#' @export
zig_zag.data.frame <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		zig_zag.default(
			x = x,
			formula = formula,
			sensitivity = sensitivity,
			minimumTrendLength = minimumTrendLength,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases zig_zag
#'
#' @export
zig_zag.matrix <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		zig_zag.default(
			x = x,
			formula = formula,
			sensitivity = sensitivity,
			minimumTrendLength = minimumTrendLength,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases zig_zag
#'
#' @export
zig_zag.xts <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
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
		zig_zag.default(
			x = x,
			formula = formula,
			sensitivity = sensitivity,
			minimumTrendLength = minimumTrendLength,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ZIGZAG_lookback <- zigZag_lookback <- zig_zag_lookback <- function(
	x,
	formula,
	sensitivity = 5,
	minimumTrendLength = 1,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ZIGZAG_lookback,
		as.double(sensitivity),
		as.integer(minimumTrendLength)
	)
}
