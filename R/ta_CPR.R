#' @export
#' @family Overlap Studies
#'
#' @title Central Pivot Range
#' @templateVar .title Central Pivot Range
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun central_pivot_range
#' @templateVar .family Overlap Studies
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
#'
#' @template returns
central_pivot_range <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("central_pivot_range")
}

#' @export
#' @usage NULL
#' @rdname central_pivot_range
#'
#' @aliases central_pivot_range
CPR <- central_pivot_range

#' @export
#' @usage NULL
#' @rdname central_pivot_range
#'
#' @aliases central_pivot_range
centralPivotRange <- central_pivot_range

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.default <- function(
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
		formula.default = ~ high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CPR,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		central_pivot_range.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		central_pivot_range.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		central_pivot_range.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
CPR_lookback <- centralPivotRange_lookback <- central_pivot_range_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CPR_lookback
	)
}

#' @usage NULL
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.plotly <- function(
	x,
	cols,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	pivotColor = .chart_variables$colorway[1L],
	topCentralPivotColor = .chart_variables$colorway[2L],
	bottomCentralPivotColor = .chart_variables$colorway[3L],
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- central_pivot_range(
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
	name <- label("CPR")

	## drawn like the Bollinger Bands; the
	## central pivot range is shaded around
	## the pivot
	traces <- list(
		list(
			y = ~UpperBand,
			name = "topCentralPivot",
			line = list(
				color = topCentralPivotColor
			)
		),
		list(
			y = ~MiddleBand,
			name = "pivot",
			fill = "tonexty",
			line = list(
				color = pivotColor
			)
		),
		list(
			y = ~LowerBand,
			name = "bottomCentralPivot",
			fill = "tonexty",
			line = list(
				color = bottomCentralPivotColor
			)
		)
	)

	traces <- modify_traces(
		traces,
		fillcolor = plotly::toRGB(
			pivotColor,
			0.2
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
#' @aliases central_pivot_range
#'
#' @export
central_pivot_range.ggplot <- function(
	x,
	cols,
	na.bridge = FALSE,
	## splice:optional-ggplot:start
	pivotColor = .chart_variables$colorway[1L],
	topCentralPivotColor = .chart_variables$colorway[2L],
	bottomCentralPivotColor = .chart_variables$colorway[3L],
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
	constructed_indicator <- central_pivot_range(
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
	## drawn like the Bollinger Bands; the
	## central pivot range is shaded around
	## the pivot
	layers <- list(
		list(
			y = "UpperBand",
			name = "topCentralPivot",
			color = topCentralPivotColor
		),
		list(
			y = "MiddleBand",
			name = "pivot",
			color = pivotColor
		),
		list(
			y = "LowerBand",
			name = "bottomCentralPivot",
			color = bottomCentralPivotColor
		),
		list(
			geom = "ribbon",
			y = "MiddleBand",
			y_upper = "UpperBand",
			y_lower = "LowerBand",
			color = pivotColor,
			alpha = 0.2
		)
	)
	name <- label("CPR")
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
