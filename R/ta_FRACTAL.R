#' @export
#' @family Momentum Indicators
#'
#' @title Williams Fractal
#' @templateVar .title Williams Fractal
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun williams_fractal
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
#' @param leftBars ([integer]). Number of bars required to be lower/higher before the pivot. Defaults to `2`.
#' @param rightBars ([integer]). Number of bars required to be lower/higher after the pivot. Defaults to `2`.
#' @template returns
williams_fractal <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	UseMethod("williams_fractal")
}

#' @export
#' @usage NULL
#' @rdname williams_fractal
#'
#' @aliases williams_fractal
FRACTAL <- williams_fractal

#' @export
#' @usage NULL
#' @rdname williams_fractal
#'
#' @aliases williams_fractal
williamsFractal <- williams_fractal

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.default <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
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
		C_impl_ta_FRACTAL,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(leftBars),
		as.integer(rightBars),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.data.frame <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		williams_fractal.default(
			x = x,
			cols = cols,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.matrix <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		williams_fractal.default(
			x = x,
			cols = cols,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.xts <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		williams_fractal.default(
			x = x,
			cols = cols,
			leftBars = leftBars,
			rightBars = rightBars,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
FRACTAL_lookback <- williamsFractal_lookback <- williams_fractal_lookback <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_FRACTAL_lookback,
		as.integer(leftBars),
		as.integer(rightBars)
	)
}

#' @usage NULL
#' @aliases williams_fractal
#'
#' @export
williams_fractal.plotly <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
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
	constructed_indicator <- williams_fractal(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		leftBars = leftBars,
		rightBars = rightBars,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	## the flag is reported rightBars bars after the pivot
	## it names, so it is drawn rightBars bars to the left;
	## the shift also moves the warm-up rows forward
	bars <- nrow(constructed_indicator)
	swing_high <- utils::tail(
		c(constructed_indicator$SwingHigh, rep(NA, rightBars)),
		bars
	)
	swing_low <- utils::tail(
		c(constructed_indicator$SwingLow, rep(NA, rightBars)),
		bars
	)
	attr(constructed_indicator, "lookback") <- max(
		attr(constructed_indicator, "lookback") - rightBars,
		0L
	)

	## the markers sit just above the high and just
	## below the low of the pivot bar, as the output
	## only flags the pivot
	high <- as.numeric(constructed_series[[1L]])
	low <- as.numeric(constructed_series[[2L]])
	offset <- 0.25 * stats::median(high - low, na.rm = TRUE)
	constructed_indicator$FractalHigh <- ifelse(
		swing_high > 0,
		high + offset,
		NA
	)
	constructed_indicator$FractalLow <- ifelse(
		swing_low > 0,
		low - offset,
		NA
	)

	name <- label("FRACTAL", leftBars, rightBars)
	traces <- list(
		list(
			y = ~FractalHigh,
			mode = "markers",
			name = label("Swing High", leftBars, rightBars),
			marker = list(
				symbol = "triangle-up",
				size = 8,
				color = .chart_variables$bullish_body
			)
		),
		list(
			y = ~FractalLow,
			mode = "markers",
			name = label("Swing Low", leftBars, rightBars),
			marker = list(
				symbol = "triangle-down",
				size = 8,
				color = .chart_variables$bearish_body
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
#' @aliases williams_fractal
#'
#' @export
williams_fractal.ggplot <- function(
	x,
	cols,
	leftBars = 2,
	rightBars = 2,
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
	constructed_indicator <- williams_fractal(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		leftBars = leftBars,
		rightBars = rightBars,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## the flag is reported rightBars bars after the pivot
	## it names, so it is drawn rightBars bars to the left;
	## the shift also moves the warm-up rows forward
	bars <- nrow(constructed_indicator)
	swing_high <- utils::tail(
		c(constructed_indicator$SwingHigh, rep(NA, rightBars)),
		bars
	)
	swing_low <- utils::tail(
		c(constructed_indicator$SwingLow, rep(NA, rightBars)),
		bars
	)
	attr(constructed_indicator, "lookback") <- max(
		attr(constructed_indicator, "lookback") - rightBars,
		0L
	)

	## the markers sit just above the high and just
	## below the low of the pivot bar, as the output
	## only flags the pivot
	high <- as.numeric(constructed_series[[1L]])
	low <- as.numeric(constructed_series[[2L]])
	offset <- 0.25 * stats::median(high - low, na.rm = TRUE)
	constructed_indicator$FractalHigh <- ifelse(
		swing_high > 0,
		high + offset,
		NA
	)
	constructed_indicator$FractalLow <- ifelse(
		swing_low > 0,
		low - offset,
		NA
	)

	name <- label("FRACTAL", leftBars, rightBars)
	layers <- list(
		list(
			y = "FractalHigh",
			geom = "point",
			shape = 24,
			name = label("Swing High", leftBars, rightBars),
			color = .chart_variables$bullish_body
		),
		list(
			y = "FractalLow",
			geom = "point",
			shape = 25,
			name = label("Swing Low", leftBars, rightBars),
			color = .chart_variables$bearish_body
		)
	)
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
