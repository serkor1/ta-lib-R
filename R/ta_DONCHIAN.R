#' @export
#' @family Overlap Studies
#'
#' @title Donchian Channels
#' @templateVar .title Donchian Channels
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun donchian_channels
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
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
donchian_channels <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("donchian_channels")
}

#' @export
#' @usage NULL
#' @rdname donchian_channels
#'
#' @aliases donchian_channels
DONCHIAN <- donchian_channels

#' @export
#' @usage NULL
#' @rdname donchian_channels
#'
#' @aliases donchian_channels
donchianChannels <- donchian_channels

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.default <- function(
	x,
	cols,
	timePeriod = 20,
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
		C_impl_ta_DONCHIAN,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		donchian_channels.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		donchian_channels.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.xts <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		donchian_channels.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
DONCHIAN_lookback <- donchianChannels_lookback <- donchian_channels_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_DONCHIAN_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.plotly <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	color = "steelblue",
	alpha = 0.2,
	## splice:optional-plotly:end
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
	constructed_indicator <- donchian_channels(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	name <- label("DONCHIAN", timePeriod)

	traces <- list(
		list(
			y = ~UpperBand,
			showlegend = FALSE
		),
		list(
			y = ~MiddleBand,
			fill = "tonexty"
		),
		list(
			y = ~LowerBand,
			fill = "tonexty",
			showlegend = FALSE
		)
	)

	traces <- modify_traces(
		traces,
		fillcolor = plotly::toRGB(
			color,
			alpha
		),
		line = list(
			color = color
		)
	)
	## splice:plotly-assembly:end

	state <- .chart_state()
	plotly_object <- build_plotly(
		init = state[["main"]],
		traces = traces,
		decorators = list(),
		name = get0(
			x = "name",
			ifnotfound = NULL
		),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases donchian_channels
#'
#' @export
donchian_channels.ggplot <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	## splice:optional-ggplot:start
	color = "steelblue",
	alpha = 0.2,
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
	constructed_indicator <- donchian_channels(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	layers <- list(
		list(y = "UpperBand", color = color),
		list(y = "MiddleBand", color = color),
		list(y = "LowerBand", color = color),
		list(
			geom = "ribbon",
			y = "MiddleBand",
			y_upper = "UpperBand",
			y_lower = "LowerBand",
			color = color,
			alpha = alpha
		)
	)
	name <- label("DONCHIAN", timePeriod)
	## splice:ggplot-assembly:end

	state <- .chart_state()
	ggplot_object <- build_ggplot(
		init = state[["main"]],
		layers = layers,
		decorators = list(),
		name = get0(
			x = "name",
			ifnotfound = NULL
		),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
