#' @export
#' @family Cycle Indicators
#'
#' @title Swiss Army Knife - Band-Pass Filter
#' @templateVar .title Swiss Army Knife - Band-Pass Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun swiss_army_knife_band_pass_filter
#' @templateVar .family Cycle Indicators
#' @templateVar .formula ~close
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
#' @param delta ([double]). Half-bandwidth as a fraction of the center period. Defaults to `0.1`.
#' @template returns
swiss_army_knife_band_pass_filter <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
	na.bridge = FALSE,
	...
) {
	UseMethod("swiss_army_knife_band_pass_filter")
}

#' @export
#' @usage NULL
#' @rdname swiss_army_knife_band_pass_filter
#'
#' @aliases swiss_army_knife_band_pass_filter
SWAK_BP <- swiss_army_knife_band_pass_filter

#' @export
#' @usage NULL
#' @rdname swiss_army_knife_band_pass_filter
#'
#' @aliases swiss_army_knife_band_pass_filter
swissArmyKnifeBandPassFilter <- swiss_army_knife_band_pass_filter

#' @usage NULL
#' @aliases swiss_army_knife_band_pass_filter
#'
#' @export
swiss_army_knife_band_pass_filter.default <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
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
		formula.default = ~close,
		...
	)
	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_SWAK_BP,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(delta),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases swiss_army_knife_band_pass_filter
#'
#' @export
swiss_army_knife_band_pass_filter.data.frame <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		swiss_army_knife_band_pass_filter.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			delta = delta,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_band_pass_filter
#'
#' @export
swiss_army_knife_band_pass_filter.matrix <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		swiss_army_knife_band_pass_filter.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			delta = delta,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_band_pass_filter
#'
#' @export
swiss_army_knife_band_pass_filter.xts <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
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
		swiss_army_knife_band_pass_filter.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			delta = delta,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
SWAK_BP_lookback <- swissArmyKnifeBandPassFilter_lookback <- swiss_army_knife_band_pass_filter_lookback <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SWAK_BP_lookback,
		as.integer(timePeriod),
		as.double(delta)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_band_pass_filter
#'
#' @export
swiss_army_knife_band_pass_filter.numeric <- function(
	x,
	formula,
	timePeriod = 20,
	delta = 0.1,
	na.bridge = FALSE,
	...
) {
	## warn if 'formula' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(formula)) {
		warning("'formula' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## calculate the indicator
	## with bare call to avoid
	## additional copies on univariate
	## output (was as.matrix before)
	x <- .Call(
		C_impl_ta_SWAK_BP,
		as.double(x),
		as.integer(timePeriod),
		as.double(delta),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (length(x) == 1L) {
		lookback <- attr(x, "lookback")
		x <- x[[1L]]
		attr(x, "lookback") <- lookback
		return(x)
	}

	x
}
