#' @export
#' @family Volume Indicators
#'
#' @title On Balance Volume
#' @templateVar .title On Balance Volume
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun on_balance_volume
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~close + volume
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
on_balance_volume <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	UseMethod("on_balance_volume")
}

#' @export
#' @usage NULL
#' @rdname on_balance_volume
#'
#' @aliases on_balance_volume
OBV <- on_balance_volume

#' @export
#' @usage NULL
#' @rdname on_balance_volume
#'
#' @aliases on_balance_volume
onBalanceVolume <- on_balance_volume

#' @usage NULL
#' @aliases on_balance_volume
#'
#' @export
on_balance_volume.default <- function(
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
		formula.default = ~ close + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_OBV,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases on_balance_volume
#'
#' @export
on_balance_volume.data.frame <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		on_balance_volume.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases on_balance_volume
#'
#' @export
on_balance_volume.matrix <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		on_balance_volume.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases on_balance_volume
#'
#' @export
on_balance_volume.xts <- function(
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
		on_balance_volume.default(
			x = x,
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
OBV_lookback <- onBalanceVolume_lookback <- on_balance_volume_lookback <- function(
	x,
	formula,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_OBV_lookback
	)
}
