#' @export
#' @family Overlap Studies
#'
#' @title Fractal Adaptive Moving Average
#' @templateVar .title Fractal Adaptive Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun fractal_adaptive_moving_average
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
fractal_adaptive_moving_average <- function(
	x,
	cols,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	UseMethod("fractal_adaptive_moving_average")
}

#' @export
#' @usage NULL
#' @rdname fractal_adaptive_moving_average
#'
#' @aliases fractal_adaptive_moving_average
FRAMA <- fractal_adaptive_moving_average

#' @export
#' @usage NULL
#' @rdname fractal_adaptive_moving_average
#'
#' @aliases fractal_adaptive_moving_average
fractalAdaptiveMovingAverage <- fractal_adaptive_moving_average

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.default <- function(
	x,
	cols,
	timePeriod = 16,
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
		C_impl_ta_FRAMA,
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
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.data.frame <- function(
	x,
	cols,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		fractal_adaptive_moving_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.matrix <- function(
	x,
	cols,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		fractal_adaptive_moving_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.xts <- function(
	x,
	cols,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		fractal_adaptive_moving_average.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
FRAMA_lookback <- fractalAdaptiveMovingAverage_lookback <- fractal_adaptive_moving_average_lookback <- function(
	x,
	cols,
	timePeriod = 16,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FRAMA_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.plotly <- function(
	x,
	cols,
	timePeriod = 16,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- fractal_adaptive_moving_average(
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
	traces <- lapply(
		setdiff(colnames(constructed_indicator), "idx"),
		function(col) {
			list(
				y = stats::as.formula(
					paste0("~", col)
				)
			)
		}
	)
	name <- label("FRAMA", timePeriod)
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
#' @aliases fractal_adaptive_moving_average
#'
#' @export
fractal_adaptive_moving_average.ggplot <- function(
	x,
	cols,
	timePeriod = 16,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- fractal_adaptive_moving_average(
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
	layers <- lapply(
		setdiff(colnames(constructed_indicator), "idx"),
		function(col) list(y = col)
	)
	name <- label("FRAMA", timePeriod)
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
