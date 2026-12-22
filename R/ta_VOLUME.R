#' @export
#' @family Volume Indicators
#'
#' @title Trading Volume
#' @templateVar .title Trading Volume
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun trading_volume
#' @templateVar .family Volume Indicator
#' @templateVar .formula ~volume + open + close
#'
## splice:documentation:start
#' @param maType A [list] of maType specifications on the form SMA(timePeriod = 20). Defaults to a single 20-period [SMA], one line per specification.
## splice:documentation:end
#'
#' @template description
#' @template returns
trading_volume <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
	na.bridge = FALSE,
	...
) {
	UseMethod("trading_volume")
}

#' @export
#' @usage NULL
#' @rdname trading_volume
#'
#' @aliases trading_volume
VOLUME <- trading_volume

#' @export
#' @usage NULL
#' @rdname trading_volume
#'
#' @aliases trading_volume
tradingVolume <- trading_volume

#' @usage NULL
#' @aliases trading_volume
#'
#' @export
trading_volume.default <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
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
		formula.default = ~ volume + open + close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_VOLUME,
		## splice:call:start
		as.double(constructed_series[[1]]),
		lapply(
			maType,
			as.maSpec
		),
		## splice:call:end
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases trading_volume
#'
#' @export
trading_volume.data.frame <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		trading_volume.default(
			x = x,
			formula = formula,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trading_volume
#'
#' @export
trading_volume.matrix <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
	na.bridge = FALSE,
	...
) {
	as.matrix(
		trading_volume.default(
			x = x,
			formula = formula,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases trading_volume
#'
#' @export
trading_volume.xts <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
	na.bridge = FALSE,
	...
) {
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}

	as.xts(
		trading_volume.default(
			x = x,
			formula = formula,
			maType = maType,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
VOLUME_lookback <- tradingVolume_lookback <- trading_volume_lookback <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_VOLUME_lookback,
		lapply(
			maType,
			as.maSpec
		)
	)
}

#' @usage NULL
#' @aliases trading_volume
#'
#' @export
trading_volume.numeric <- function(
	x,
	formula,
	maType = list(SMA(timePeriod = 20)),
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

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_VOLUME,
		## splice:numeric:start
		as.double(x),
		lapply(
			maType,
			as.maSpec
		),
		## splice:numeric:end
		as.logical(na.bridge)
	)

	## extract 'lookback' attribute
	lookback_attribute <- attr(x, "lookback", TRUE)

	## bind the columns to a <matrix>; there
	## is no index for vectors
	x <- do.call(
		what = cbind,
		args = unclass(x)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}

	attr(x, "lookback") <- lookback_attribute

	x
}
