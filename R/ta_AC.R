#' @export
#' @family Momentum Indicators
#'
#' @title Accelerator/Decelerator Oscillator
#' @templateVar .title Accelerator/Decelerator Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun accelerator_decelerator_oscillator
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~high + low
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
#' @param fastPeriod ([integer]). Period of the fast MA. Defaults to `5`.
#' @param slowPeriod ([integer]). Period of the slow MA. Defaults to `34`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `5`.
#' @template returns
accelerator_decelerator_oscillator <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	UseMethod("accelerator_decelerator_oscillator")
}

#' @export
#' @usage NULL
#' @rdname accelerator_decelerator_oscillator
#'
#' @aliases accelerator_decelerator_oscillator
AC <- accelerator_decelerator_oscillator

#' @export
#' @usage NULL
#' @rdname accelerator_decelerator_oscillator
#'
#' @aliases accelerator_decelerator_oscillator
acceleratorDeceleratorOscillator <- accelerator_decelerator_oscillator

#' @usage NULL
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.default <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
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
		formula.default = ~ high + low,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_AC,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.data.frame <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		accelerator_decelerator_oscillator.default(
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.matrix <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		accelerator_decelerator_oscillator.default(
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.xts <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		accelerator_decelerator_oscillator.default(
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
AC_lookback <- acceleratorDeceleratorOscillator_lookback <- accelerator_decelerator_oscillator_lookback <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_AC_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.plotly <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- accelerator_decelerator_oscillator(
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
	## bars are bearish when AC falls below the
	## previous bar; bars without a predecessor are bullish
	constructed_indicator$direction <- c(
		FALSE,
		diff(constructed_indicator$AC) < 0
	) %in%
		TRUE

	name <- label("AC", fastPeriod, slowPeriod, signalPeriod)

	traces <- list(
		plotly_line(0),
		list(
			y = ~AC,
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
				"Accelerator/Decelerator Oscillator"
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
#' @aliases accelerator_decelerator_oscillator
#'
#' @export
accelerator_decelerator_oscillator.ggplot <- function(
	x,
	cols,
	fastPeriod = 5,
	slowPeriod = 34,
	signalPeriod = 5,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- accelerator_decelerator_oscillator(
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
	## bars are bearish when AC falls below the
	## previous bar; bars without a predecessor are bullish
	constructed_indicator$direction <- c(
		FALSE,
		diff(constructed_indicator$AC) < 0
	) %in%
		TRUE

	layers <- list(
		ggplot_line(0),
		list(
			y = "AC",
			geom = "bar",
			direction = "direction",
			colors = c(
				.chart_variables$bullish_body,
				.chart_variables$bearish_body
			)
		)
	)
	name <- label("AC", fastPeriod, slowPeriod, signalPeriod)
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
				"Accelerator/Decelerator Oscillator"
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
