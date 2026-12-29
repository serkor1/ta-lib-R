#' @export
#' @family Momentum Indicators
#'
#' @title Know Sure Thing with controllable MA type
#' @templateVar .title Know Sure Thing with controllable MA type
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun know_sure_thing_with_controllable_ma_type
#' @templateVar .family Momentum Indicators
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
#' @param roc1Period ([integer]). Rate-of-change period of leg 1. Defaults to `10`.
#' @param roc2Period ([integer]). Rate-of-change period of leg 2. Defaults to `15`.
#' @param roc3Period ([integer]). Rate-of-change period of leg 3. Defaults to `20`.
#' @param roc4Period ([integer]). Rate-of-change period of leg 4. Defaults to `30`.
#' @param ma1Period ([integer]). Smoothing period of leg 1. Defaults to `10`.
#' @param ma2Period ([integer]). Smoothing period of leg 2. Defaults to `10`.
#' @param ma3Period ([integer]). Smoothing period of leg 3. Defaults to `10`.
#' @param ma4Period ([integer]). Smoothing period of leg 4. Defaults to `15`.
#' @param signalPeriod ([integer]). Smoothing period of the signal line. Defaults to `9`.
#' @param rocMa ([integer]). Type of Moving Average smoothing the four legs. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @param signalMa ([integer]). Type of Moving Average for signal line. Defaults to `0` ([SMA]). Can also be passed as talib::SMA. See [maType] for the available codes.
#' @template returns
know_sure_thing_with_controllable_ma_type <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("know_sure_thing_with_controllable_ma_type")
}

#' @export
#' @usage NULL
#' @rdname know_sure_thing_with_controllable_ma_type
#'
#' @aliases know_sure_thing_with_controllable_ma_type
KSTEXT <- know_sure_thing_with_controllable_ma_type

#' @export
#' @usage NULL
#' @rdname know_sure_thing_with_controllable_ma_type
#'
#' @aliases know_sure_thing_with_controllable_ma_type
knowSureThingWithControllableMaType <- know_sure_thing_with_controllable_ma_type

#' @usage NULL
#' @aliases know_sure_thing_with_controllable_ma_type
#'
#' @export
know_sure_thing_with_controllable_ma_type.default <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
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
		C_impl_ta_KSTEXT,
		constructed_series[[1]],
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(ma1Period),
		as.integer(ma2Period),
		as.integer(ma3Period),
		as.integer(ma4Period),
		as.integer(signalPeriod),
		as.maType(rocMa),
		as.maType(signalMa),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases know_sure_thing_with_controllable_ma_type
#'
#' @export
know_sure_thing_with_controllable_ma_type.data.frame <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		know_sure_thing_with_controllable_ma_type.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			ma1Period = ma1Period,
			ma2Period = ma2Period,
			ma3Period = ma3Period,
			ma4Period = ma4Period,
			signalPeriod = signalPeriod,
			rocMa = rocMa,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases know_sure_thing_with_controllable_ma_type
#'
#' @export
know_sure_thing_with_controllable_ma_type.matrix <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		know_sure_thing_with_controllable_ma_type.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			ma1Period = ma1Period,
			ma2Period = ma2Period,
			ma3Period = ma3Period,
			ma4Period = ma4Period,
			signalPeriod = signalPeriod,
			rocMa = rocMa,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases know_sure_thing_with_controllable_ma_type
#'
#' @export
know_sure_thing_with_controllable_ma_type.xts <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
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
		know_sure_thing_with_controllable_ma_type.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			ma1Period = ma1Period,
			ma2Period = ma2Period,
			ma3Period = ma3Period,
			ma4Period = ma4Period,
			signalPeriod = signalPeriod,
			rocMa = rocMa,
			signalMa = signalMa,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
KSTEXT_lookback <- knowSureThingWithControllableMaType_lookback <- know_sure_thing_with_controllable_ma_type_lookback <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KSTEXT_lookback,
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(ma1Period),
		as.integer(ma2Period),
		as.integer(ma3Period),
		as.integer(ma4Period),
		as.integer(signalPeriod),
		as.maType(rocMa),
		as.maType(signalMa)
	)
}

#' @usage NULL
#' @aliases know_sure_thing_with_controllable_ma_type
#'
#' @export
know_sure_thing_with_controllable_ma_type.numeric <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	ma1Period = 10,
	ma2Period = 10,
	ma3Period = 10,
	ma4Period = 15,
	signalPeriod = 9,
	rocMa = 0,
	signalMa = 0,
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
		C_impl_ta_KSTEXT,
		as.double(x),
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(ma1Period),
		as.integer(ma2Period),
		as.integer(ma3Period),
		as.integer(ma4Period),
		as.integer(signalPeriod),
		as.maType(rocMa),
		as.maType(signalMa),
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
