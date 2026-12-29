#' @export
#' @family Momentum Indicators
#'
#' @title Know Sure Thing (Pring)
#' @templateVar .title Know Sure Thing (Pring)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun know_sure_thing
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
#' @param sma1Period ([integer]). Smoothing period of leg 1. Defaults to `10`.
#' @param sma2Period ([integer]). Smoothing period of leg 2. Defaults to `10`.
#' @param sma3Period ([integer]). Smoothing period of leg 3. Defaults to `10`.
#' @param sma4Period ([integer]). Smoothing period of leg 4. Defaults to `15`.
#' @param signalPeriod ([integer]). Smoothing period of the signal line. Defaults to `9`.
#' @template returns
know_sure_thing <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("know_sure_thing")
}

#' @export
#' @usage NULL
#' @rdname know_sure_thing
#'
#' @aliases know_sure_thing
KST <- know_sure_thing

#' @export
#' @usage NULL
#' @rdname know_sure_thing
#'
#' @aliases know_sure_thing
knowSureThing <- know_sure_thing

#' @usage NULL
#' @aliases know_sure_thing
#'
#' @export
know_sure_thing.default <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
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
		C_impl_ta_KST,
		constructed_series[[1]],
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(sma1Period),
		as.integer(sma2Period),
		as.integer(sma3Period),
		as.integer(sma4Period),
		as.integer(signalPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases know_sure_thing
#'
#' @export
know_sure_thing.data.frame <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		know_sure_thing.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			sma1Period = sma1Period,
			sma2Period = sma2Period,
			sma3Period = sma3Period,
			sma4Period = sma4Period,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases know_sure_thing
#'
#' @export
know_sure_thing.matrix <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		know_sure_thing.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			sma1Period = sma1Period,
			sma2Period = sma2Period,
			sma3Period = sma3Period,
			sma4Period = sma4Period,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases know_sure_thing
#'
#' @export
know_sure_thing.xts <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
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
		know_sure_thing.default(
			x = x,
			formula = formula,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			roc3Period = roc3Period,
			roc4Period = roc4Period,
			sma1Period = sma1Period,
			sma2Period = sma2Period,
			sma3Period = sma3Period,
			sma4Period = sma4Period,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
KST_lookback <- knowSureThing_lookback <- know_sure_thing_lookback <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KST_lookback,
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(sma1Period),
		as.integer(sma2Period),
		as.integer(sma3Period),
		as.integer(sma4Period),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases know_sure_thing
#'
#' @export
know_sure_thing.numeric <- function(
	x,
	formula,
	roc1Period = 10,
	roc2Period = 15,
	roc3Period = 20,
	roc4Period = 30,
	sma1Period = 10,
	sma2Period = 10,
	sma3Period = 10,
	sma4Period = 15,
	signalPeriod = 9,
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
		C_impl_ta_KST,
		as.double(x),
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(roc3Period),
		as.integer(roc4Period),
		as.integer(sma1Period),
		as.integer(sma2Period),
		as.integer(sma3Period),
		as.integer(sma4Period),
		as.integer(signalPeriod),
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
