#' @export
#' @family Overlap Studies
#'
#' @title MESA Adaptive Moving Average
#' @templateVar .title MESA Adaptive Moving Average
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun mesa_adaptive_moving_average
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @details
#' When passed without 'x', [mesa_adaptive_moving_average] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#' @param fastLimit ([double]). Upper limit use in the adaptive algorithm. Defaults to `0.5`.
#' @param slowLimit ([double]). Lower limit use in the adaptive algorithm. Defaults to `0.05`.
#' @template returns
mesa_adaptive_moving_average <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
	cols,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing mesa_adaptive_moving_average functions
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
				fastLimit = if (missing(fastLimit)) {
					0.5
				} else {
					as.double(fastLimit)
				},
				slowLimit = if (missing(slowLimit)) {
					0.05
				} else {
					as.double(slowLimit)
				},
				maType = 7L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("mesa_adaptive_moving_average")
}

#' @export
#' @usage NULL
#' @rdname mesa_adaptive_moving_average
#'
#' @aliases mesa_adaptive_moving_average
MAMA <- mesa_adaptive_moving_average

#' @export
#' @usage NULL
#' @rdname mesa_adaptive_moving_average
#'
#' @aliases mesa_adaptive_moving_average
mesaAdaptiveMovingAverage <- mesa_adaptive_moving_average

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.default <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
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
		C_impl_ta_MAMA,
		constructed_series[[1]],
		as.double(fastLimit),
		as.double(slowLimit),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.data.frame <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		mesa_adaptive_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			fastLimit = fastLimit,
			slowLimit = slowLimit,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.matrix <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		mesa_adaptive_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			fastLimit = fastLimit,
			slowLimit = slowLimit,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.xts <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		mesa_adaptive_moving_average.default(
			x = x,
			timePeriod = timePeriod,
			fastLimit = fastLimit,
			slowLimit = slowLimit,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.numeric <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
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
		C_impl_ta_MAMA,
		as.double(x),
		as.double(fastLimit),
		as.double(slowLimit),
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
MAMA_lookback <- mesaAdaptiveMovingAverage_lookback <- mesa_adaptive_moving_average_lookback <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MAMA_lookback,
		as.double(fastLimit),
		as.double(slowLimit)
	)
}

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.plotly <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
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
	constructed_indicator <- mesa_adaptive_moving_average(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		fastLimit = fastLimit,
		slowLimit = slowLimit,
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
					y = ~MAMA,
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
					c("MAMA", "idx")
				),
				function(column) {
					list(
						y = stats::as.formula(paste0("~", column)),
						name = label(column, fastLimit, slowLimit),
						line = list(dash = "dash"),
						legendgroup = "MovingAverage",
						legendgrouptitle = list(
							text = "Moving Averages"
						)
					)
				}
			)
		),
		name = label("MAMA", fastLimit, slowLimit),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases mesa_adaptive_moving_average
#'
#' @export
mesa_adaptive_moving_average.ggplot <- function(
	x,
	timePeriod = 30,
	fastLimit = 0.5,
	slowLimit = 0.05,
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
	constructed_indicator <- mesa_adaptive_moving_average(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		fastLimit = fastLimit,
		slowLimit = slowLimit,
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
					y = "MAMA"
				)
			),
			## outputs besides the moving
			## average itself, eg FAMA,
			## are drawn dashed
			lapply(
				setdiff(
					names(constructed_indicator),
					c("MAMA", "idx")
				),
				function(column) {
					list(
						y = column,
						name = label(column, fastLimit, slowLimit),
						dash = TRUE
					)
				}
			)
		),
		name = label("MAMA", fastLimit, slowLimit),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
