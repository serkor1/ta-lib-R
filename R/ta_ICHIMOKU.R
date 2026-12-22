#' @export
#' @family Overlap Studies
#'
#' @title Ichimoku Kinko Hyo
#' @templateVar .title Ichimoku Kinko Hyo
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ichimoku_kinko_hyo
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
#' @details
#' On a chart the two leading spans, and the cloud between them, are
#' drawn `kijunPeriod` bars ahead of the bar that computed them. The
#' x-axis is not extended, so the part of the cloud beyond the last
#' bar is not drawn. The returned values themselves are not shifted.
## splice:documentation:end
#'
#' @template description
#' @param tenkanPeriod ([integer]). Period of the conversion line. Defaults to `9`.
#' @param kijunPeriod ([integer]). Period of the base line, and the forward shift of the two spans. Defaults to `26`.
#' @param senkouBPeriod ([integer]). Period of the second leading span. Defaults to `52`.
#' @template returns
ichimoku_kinko_hyo <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	UseMethod("ichimoku_kinko_hyo")
}

#' @export
#' @usage NULL
#' @rdname ichimoku_kinko_hyo
#'
#' @aliases ichimoku_kinko_hyo
ICHIMOKU <- ichimoku_kinko_hyo

#' @export
#' @usage NULL
#' @rdname ichimoku_kinko_hyo
#'
#' @aliases ichimoku_kinko_hyo
ichimokuKinkoHyo <- ichimoku_kinko_hyo

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.default <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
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
		C_impl_ta_ICHIMOKU,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(tenkanPeriod),
		as.integer(kijunPeriod),
		as.integer(senkouBPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.data.frame <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ichimoku_kinko_hyo.default(
			x = x,
			formula = formula,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.matrix <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ichimoku_kinko_hyo.default(
			x = x,
			formula = formula,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.xts <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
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
		ichimoku_kinko_hyo.default(
			x = x,
			formula = formula,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
ICHIMOKU_lookback <- ichimokuKinkoHyo_lookback <- ichimoku_kinko_hyo_lookback <- function(
	x,
	formula,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ICHIMOKU_lookback,
		as.integer(tenkanPeriod),
		as.integer(kijunPeriod),
		as.integer(senkouBPeriod)
	)
}
