#' @export
#' @family Overlap Studies
#'
#' @title Exponential Moving Average
#' @templateVar .title Exponential Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun exponential_moving_average
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @details
#' When passed without 'x', [exponential_moving_average] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
exponential_moving_average <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing exponential_moving_average functions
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
				maType = 1L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("exponential_moving_average")
}

#' @export
#' @usage NULL
#' @rdname exponential_moving_average
#'
#' @aliases exponential_moving_average
EMA <- exponential_moving_average

#' @export
#' @usage NULL
#' @rdname exponential_moving_average
#'
#' @aliases exponential_moving_average
exponentialMovingAverage <- exponential_moving_average

#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.default <- function(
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
		C_impl_ta_EMA,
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
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.data.frame <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.matrix <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.xts <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		exponential_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.numeric <- function(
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
		C_impl_ta_EMA,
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
EMA_lookback <- exponentialMovingAverage_lookback <- exponential_moving_average_lookback <- function(
	x,
	timePeriod = 30,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_EMA_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.plotly <- function(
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
	constructed_indicator <- exponential_moving_average(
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
		traces = c(
			list(
				list(
					y = ~EMA,
					legendgroup = "MovingAverage",
					legendgrouptitle = list(
						text = "Moving Averages"
					)
				)
			),
			## outputs besides the moving
			## average itself, eg FAMA,
			## are drawn dashed
			lapply(
				setdiff(
					names(constructed_indicator),
					c("EMA", "idx")
				),
				function(column) {
					list(
						y = stats::as.formula(paste0("~", column)),
						name = label(column, timePeriod),
						line = list(dash = "dash"),
						legendgroup = "MovingAverage",
						legendgrouptitle = list(
							text = "Moving Averages"
						)
					)
				}
			)
		),
		name = label("EMA", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases exponential_moving_average
#'
#' @export
exponential_moving_average.ggplot <- function(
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
	constructed_indicator <- exponential_moving_average(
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
		layers = c(
			list(
				list(
					y = "EMA"
				)
			),
			## outputs besides the moving
			## average itself, eg FAMA,
			## are drawn dashed
			lapply(
				setdiff(
					names(constructed_indicator),
					c("EMA", "idx")
				),
				function(column) {
					list(
						y = column,
						name = label(column, timePeriod),
						dash = TRUE
					)
				}
			)
		),
		name = label("EMA", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
