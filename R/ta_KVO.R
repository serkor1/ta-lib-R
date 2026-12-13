#' @export
#' @family Volume Indicators
#'
#' @title Klinger Volume Oscillator
#' @templateVar .title Klinger Volume Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun klinger_volume_oscillator
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + close + volume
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
#' @param fastPeriod ([integer]). Period of the faster smoothing of the volume force. Defaults to `34`.
#' @param slowPeriod ([integer]). Period of the slower smoothing of the volume force. Defaults to `55`.
#' @param signalPeriod ([integer]). Smoothing for the trigger line. Defaults to `13`.
#' @template returns
klinger_volume_oscillator <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("klinger_volume_oscillator")
}

#' @export
#' @usage NULL
#' @rdname klinger_volume_oscillator
#'
#' @aliases klinger_volume_oscillator
KVO <- klinger_volume_oscillator

#' @export
#' @usage NULL
#' @rdname klinger_volume_oscillator
#'
#' @aliases klinger_volume_oscillator
klingerVolumeOscillator <- klinger_volume_oscillator

#' @usage NULL
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.default <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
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
		formula.default = ~ high + low + close + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_KVO,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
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
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.data.frame <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		klinger_volume_oscillator.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.matrix <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		klinger_volume_oscillator.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.xts <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		klinger_volume_oscillator.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
KVO_lookback <- klingerVolumeOscillator_lookback <- klinger_volume_oscillator_lookback <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_KVO_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.plotly <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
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
		formula.default = ~ high + low + close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- klinger_volume_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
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
	name <- label("KVO", fastPeriod, slowPeriod, signalPeriod)

	traces <- list(
		plotly_line(0),
		list(
			y = ~KVO,
			name = label("KVO", fastPeriod, slowPeriod)
		),
		list(
			y = ~KVOSignal,
			name = label("Signal", signalPeriod),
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
				"Klinger Volume Oscillator"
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
#' @aliases klinger_volume_oscillator
#'
#' @export
klinger_volume_oscillator.ggplot <- function(
	x,
	cols,
	fastPeriod = 34,
	slowPeriod = 55,
	signalPeriod = 13,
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
		formula.default = ~ high + low + close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- klinger_volume_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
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
	layers <- list(
		ggplot_line(0),
		list(
			y = "KVO",
			name = label("KVO", fastPeriod, slowPeriod)
		),
		list(
			y = "KVOSignal",
			name = label("Signal", signalPeriod),
			dash = TRUE
		)
	)
	name <- label("KVO", fastPeriod, slowPeriod, signalPeriod)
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
				"Klinger Volume Oscillator"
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
