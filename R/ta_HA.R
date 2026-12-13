#' @export
#' @family Price Transform
#'
#' @title Heikin-Ashi Candles
#' @templateVar .title Heikin-Ashi Candles
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun heikin_ashi_candles
#' @templateVar .family Price Transform
#' @templateVar .formula ~open + high + low + close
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
heikin_ashi_candles <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("heikin_ashi_candles")
}

#' @export
#' @usage NULL
#' @rdname heikin_ashi_candles
#'
#' @aliases heikin_ashi_candles
HA <- heikin_ashi_candles

#' @export
#' @usage NULL
#' @rdname heikin_ashi_candles
#'
#' @aliases heikin_ashi_candles
heikinAshiCandles <- heikin_ashi_candles

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.default <- function(
	x,
	cols,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_HA,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		heikin_ashi_candles.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		heikin_ashi_candles.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		heikin_ashi_candles.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
HA_lookback <- heikinAshiCandles_lookback <- heikin_ashi_candles_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_HA_lookback
	)
}

#' @usage NULL
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.plotly <- function(
	x,
	cols,
	na.bridge = FALSE,
	## splice:optional-plotly:start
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- heikin_ashi_candles(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	## Heikin-Ashi is read as candles, not as
	## four lines; mode is a scatter attribute
	## that candlestick traces reject
	name <- label("HA")
	traces <- list(
		list(
			type = "candlestick",
			mode = NULL,
			open = ~HAOpen,
			high = ~HAHigh,
			low = ~HALow,
			close = ~HAClose,
			increasing = list(
				line = list(
					color = .chart_variables$bullish_border,
					width = 1
				),
				fillcolor = .chart_variables$bullish_body
			),
			decreasing = list(
				line = list(
					color = .chart_variables$bearish_border,
					width = 1
				),
				fillcolor = .chart_variables$bearish_body
			)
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
#' @aliases heikin_ashi_candles
#'
#' @export
heikin_ashi_candles.ggplot <- function(
	x,
	cols,
	na.bridge = FALSE,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- heikin_ashi_candles(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## Heikin-Ashi is read as candles,
	## not as four lines
	layers <- list(
		list(
			geom = "candlestick",
			open = "HAOpen",
			high = "HAHigh",
			low = "HALow",
			close = "HAClose"
		)
	)
	name <- label("HA")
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
