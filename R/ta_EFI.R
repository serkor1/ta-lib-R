#' @export
#' @family Volume Indicators
#'
#' @title Elder's Force Index
#' @templateVar .title Elder's Force Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun elders_force_index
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
elders_force_index <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("elders_force_index")
}

#' @export
#' @usage NULL
#' @rdname elders_force_index
#'
#' @aliases elders_force_index
EFI <- elders_force_index

#' @export
#' @usage NULL
#' @rdname elders_force_index
#'
#' @aliases elders_force_index
eldersForceIndex <- elders_force_index

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.default <- function(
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
		formula.default = ~ close + volume,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_EFI,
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
#' @aliases elders_force_index
#'
#' @export
elders_force_index.data.frame <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		elders_force_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.matrix <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		elders_force_index.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.xts <- function(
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
		elders_force_index.default(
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
EFI_lookback <- eldersForceIndex_lookback <- elders_force_index_lookback <- function(
	x,
	formula,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_EFI_lookback,
		as.integer(timePeriod)
	)
}
