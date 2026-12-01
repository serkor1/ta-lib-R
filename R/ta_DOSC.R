#' @export
#' @family Momentum Indicators
#'
#' @title Derivative Oscillator
#' @templateVar .title Derivative Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun derivative_oscillator
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param firstSmoothingPeriod ([integer]). Period of the first smoothing, applied to the RSI. Defaults to `5`.
#' @param secondSmoothingPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `3`.
#' @param signalPeriod ([integer]). Period of the simple average subtracted from the smoothed line. Defaults to `9`.
#' @template returns
derivative_oscillator <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("derivative_oscillator")
}

#' @export
#' @usage NULL
#' @rdname derivative_oscillator
#'
#' @aliases derivative_oscillator
DOSC <- derivative_oscillator

#' @export
#' @usage NULL
#' @rdname derivative_oscillator
#'
#' @aliases derivative_oscillator
derivativeOscillator <- derivative_oscillator

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.default <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula = cols,
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_DOSC,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.data.frame <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		derivative_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.matrix <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		derivative_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.xts <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		derivative_oscillator.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
DOSC_lookback <- derivativeOscillator_lookback <- derivative_oscillator_lookback <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_DOSC_lookback,
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.numeric <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	## warn if 'cols' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(cols)) {
		warning("'cols' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## strip talib-produced leading NAs
	lookback <- attr(x, "lookback", exact = TRUE)
	lead <- if (is.null(lookback)) 0L else as.integer(lookback)

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_DOSC,
		as.double(x),
		as.integer(timePeriod),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(signalPeriod),
		as.integer(lead),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.plotly <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	## splice:optional-plotly:end
	title,
	...
) {
	## check that input value
	## 'x' is <plotly>-object
	assert_plotly_object(x)

	## check that input value
	## 'cols' is a <formula>-objet
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series from
	## {plotly}-object
	constructed_series <- series(
		x = x,
		formula = cols,
		formula.default = ~close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- derivative_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		firstSmoothingPeriod = firstSmoothingPeriod,
		secondSmoothingPeriod = secondSmoothingPeriod,
		signalPeriod = signalPeriod,
		na.bridge = TRUE
	)

	## the constructed indicator
	## always returns excpected
	## columns which can be passed
	## down to add_last_values()
	values_to_extract <- colnames(constructed_indicator)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	## bars below zero are bearish;
	## missing values count as bullish
	constructed_indicator$direction <- !is.na(constructed_indicator$DOSC) &
		constructed_indicator$DOSC < 0

	name <- label(
		"DOSC",
		timePeriod,
		firstSmoothingPeriod,
		secondSmoothingPeriod,
		signalPeriod
	)

	traces <- list(
		plotly_line(0),
		list(
			y = ~DOSC,
			color = ~direction,
			colors = c(
				.chart_variables$bullish_body,
				.chart_variables$bearish_body
			),
			type = 'bar',
			mode = NULL,
			showlegend = FALSE
		)
	)
	## splice:plotly-assembly:end

	plotly_object <- add_last_value_ly(
		build_plotly(
			init = plotly_init(),
			traces = traces,
			decorators = get0(
				x = "decorators",
				ifnotfound = list()
			),
			name = get0(
				x = "name",
				ifnotfound = NULL
			),
			data = constructed_indicator,
			title = if (missing(title)) {
				"Derivative Oscillator"
			} else {
				title
			}
		),
		data = constructed_indicator[, values_to_extract, drop = FALSE],
		values_to_extract = values_to_extract,
		name = get0(x = "name", ifnotfound = NULL)
	)

	state <- .chart_state()
	state$sub <- c(state$sub, list(plotly_object))

	plotly_object
}

#' @usage NULL
#' @aliases derivative_oscillator
#'
#' @export
derivative_oscillator.ggplot <- function(
	x,
	cols,
	timePeriod = 14,
	firstSmoothingPeriod = 5,
	secondSmoothingPeriod = 3,
	signalPeriod = 9,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	## splice:optional-ggplot:end
	...
) {
	## check ggplot2 availability
	assert_ggplot2()

	## check that input value
	## 'cols' is a <formula>-objet
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series from
	## {ggplot}-object
	constructed_series <- series(
		x = x,
		formula = cols,
		formula.default = ~close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- derivative_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		firstSmoothingPeriod = firstSmoothingPeriod,
		secondSmoothingPeriod = secondSmoothingPeriod,
		signalPeriod = signalPeriod,
		na.bridge = TRUE
	)

	## the constructed indicator
	## always returns expected
	## columns which can be passed
	## down to add_last_value_gg()
	values_to_extract <- colnames(constructed_indicator)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## bars below zero are bearish;
	## missing values count as bullish
	constructed_indicator$direction <- !is.na(constructed_indicator$DOSC) &
		constructed_indicator$DOSC < 0
	layers <- list(
		ggplot_line(0),
		list(
			y = "DOSC",
			geom = "bar",
			direction = "direction",
			colors = c(
				.chart_variables$bullish_body,
				.chart_variables$bearish_body
			)
		)
	)
	name <- label(
		"DOSC",
		timePeriod,
		firstSmoothingPeriod,
		secondSmoothingPeriod,
		signalPeriod
	)
	## splice:ggplot-assembly:end

	ggplot_object <- add_last_value_gg(
		build_ggplot(
			init = ggplot_init(),
			layers = layers,
			decorators = get0(
				x = "decorators",
				ifnotfound = list()
			),
			name = get0(
				x = "name",
				ifnotfound = NULL
			),
			data = constructed_indicator,
			title = if (missing(title)) {
				"Derivative Oscillator"
			} else {
				title
			}
		),
		data = constructed_indicator[, values_to_extract, drop = FALSE],
		values_to_extract = values_to_extract,
		name = get0(x = "name", ifnotfound = NULL)
	)

	state <- .chart_state()
	state$sub <- c(state$sub, list(ggplot_object))

	ggplot_object
}
