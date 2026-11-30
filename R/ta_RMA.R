#' @export
#' @family Overlap Studies
#'
#' @title Wilder&apos;s Smoothed Moving Average
#' @templateVar .title Wilder&apos;s Smoothed Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun wider_smoothed_moving_averge
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @details
#' When passed without 'x', [wider_smoothed_moving_averge] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
wider_smoothed_moving_averge <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing wider_smoothed_moving_averge functions
	## as a Moving Average Specification
	if (missing(x)) {
		## construct Moving Average specification
		## from call
		x <- structure(
			list(
				timePeriod = if (missing(timePeriod)) {
					30L
				} else {
					as.integer(timePeriod)
				},
				maType = 13L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("wider_smoothed_moving_averge")
}

#' @export
#' @usage NULL
#' @rdname wider_smoothed_moving_averge
#'
#' @aliases wider_smoothed_moving_averge
RMA <- wider_smoothed_moving_averge

#' @export
#' @usage NULL
#' @rdname wider_smoothed_moving_averge
#'
#' @aliases wider_smoothed_moving_averge
widerSmoothedMovingAverge <- wider_smoothed_moving_averge

#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.default <- function(
	x,
	timePeriod = 30,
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
		formula.default = ~close,
		formula = cols,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_RMA,
		constructed_series[[1]],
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
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.data.frame <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		wider_smoothed_moving_averge.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.matrix <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		wider_smoothed_moving_averge.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.xts <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		wider_smoothed_moving_averge.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.numeric <- function(
	x,
	timePeriod = 30,
	cols,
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

	## pass to 'C' directly
	## with the input vector
	x <- .Call(
		C_impl_ta_RMA,
		as.double(x),
		as.integer(timePeriod),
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
RMA_lookback <- widerSmoothedMovingAverge_lookback <- wider_smoothed_moving_averge_lookback <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RMA_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.plotly <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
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
	constructed_indicator <- wider_smoothed_moving_averge(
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
	state <- .chart_state()
	plotly_object <- build_plotly(
		init = state[["main"]],
		traces = list(
			list(
				y = ~ constructed_indicator[["RMA"]][
					-(1:attr(constructed_indicator, "lookback", TRUE))
				],
				legendgroup = "MovingAverage",
				legendgrouptitle = list(
					text = "Moving Averages"
				)
			)
		),
		name = label("RMA", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases wider_smoothed_moving_averge
#'
#' @export
wider_smoothed_moving_averge.ggplot <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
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
	constructed_indicator <- wider_smoothed_moving_averge(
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
	state <- .chart_state()
	ggplot_object <- build_ggplot(
		init = state[["main"]],
		layers = list(
			list(
				y = "RMA"
			)
		),
		name = label("RMA", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
