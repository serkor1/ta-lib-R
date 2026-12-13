#' @export
#' @family Momentum Indicators
#'
#' @title WaveTrend Oscillator
#' @templateVar .title WaveTrend Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun wavetrend_oscillator
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~high + low + close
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
#' @param channelPeriod ([integer]). Period of the price channel, used by both the average and the deviation. Defaults to `10`.
#' @param averagePeriod ([integer]). Smoothing for the oscillator line. Defaults to `21`.
#' @param signalPeriod ([integer]). Simple average of the oscillator line, making the signal line. Defaults to `4`.
#' @template returns
wavetrend_oscillator <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	UseMethod("wavetrend_oscillator")
}

#' @export
#' @usage NULL
#' @rdname wavetrend_oscillator
#'
#' @aliases wavetrend_oscillator
WAVETREND <- wavetrend_oscillator

#' @export
#' @usage NULL
#' @rdname wavetrend_oscillator
#'
#' @aliases wavetrend_oscillator
wavetrendOscillator <- wavetrend_oscillator

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.default <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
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
		formula.default = ~ high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_WAVETREND,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(channelPeriod),
		as.integer(averagePeriod),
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
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.data.frame <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		wavetrend_oscillator.default(
			x = x,
			cols = cols,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.matrix <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		wavetrend_oscillator.default(
			x = x,
			cols = cols,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.xts <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		wavetrend_oscillator.default(
			x = x,
			cols = cols,
			channelPeriod = channelPeriod,
			averagePeriod = averagePeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
WAVETREND_lookback <- wavetrendOscillator_lookback <- wavetrend_oscillator_lookback <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_WAVETREND_lookback,
		as.integer(channelPeriod),
		as.integer(averagePeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.plotly <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	inner_bound = 53,
	outer_bound = 60,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- wavetrend_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		channelPeriod = channelPeriod,
		averagePeriod = averagePeriod,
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
	name <- label("WAVETREND")

	## the levels are symmetric around zero
	traces <- list(
		plotly_line(-outer_bound),
		plotly_line(-inner_bound),
		plotly_line(0),
		plotly_line(inner_bound),
		plotly_line(outer_bound),
		list(
			y = ~WT1,
			name = label("WT1", channelPeriod, averagePeriod)
		),
		list(
			y = ~WT2,
			name = label("WT2", signalPeriod),
			line = list(dash = "dash")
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
				"WaveTrend Oscillator"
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
#' @aliases wavetrend_oscillator
#'
#' @export
wavetrend_oscillator.ggplot <- function(
	x,
	cols,
	channelPeriod = 10,
	averagePeriod = 21,
	signalPeriod = 4,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	inner_bound = 53,
	outer_bound = 60,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- wavetrend_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		channelPeriod = channelPeriod,
		averagePeriod = averagePeriod,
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
	## the levels are symmetric around zero
	layers <- list(
		ggplot_line(-outer_bound),
		ggplot_line(-inner_bound),
		ggplot_line(0),
		ggplot_line(inner_bound),
		ggplot_line(outer_bound),
		list(
			y = "WT1",
			name = label("WT1", channelPeriod, averagePeriod)
		),
		list(
			y = "WT2",
			name = label("WT2", signalPeriod),
			dash = TRUE
		)
	)
	name <- label("WAVETREND")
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
				"WaveTrend Oscillator"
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
