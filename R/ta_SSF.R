#' @export
#' @family Overlap Studies
#'
#' @title Ehlers SuperSmoother Filter
#' @templateVar .title Ehlers SuperSmoother Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ehlers_supersmoother_filter
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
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
#' @details
#' When passed without 'x', [ehlers_supersmoother_filter] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#'
#' When called without 'x' it will return a named list which is used for the
#' indicators that supports various Moving Average specifications.
#'
#' @template description
#'
#' @template returns
ehlers_supersmoother_filter <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	## if 'x' is missing ehlers_supersmoother_filter functions
	## as a Moving Average Specification
	if (missing(x)) {
		## construct Moving Average specification
		## from call
		x <- structure(
			list(
				timePeriod = if (missing(timePeriod)) {
					10L
				} else {
					as.integer(timePeriod)
				},
				maType = 16L
			),
			class = "maType"
		)

		return(x)
	}

	UseMethod("ehlers_supersmoother_filter")
}

#' @export
#' @usage NULL
#' @rdname ehlers_supersmoother_filter
#'
#' @aliases ehlers_supersmoother_filter
SSF <- ehlers_supersmoother_filter

#' @export
#' @usage NULL
#' @rdname ehlers_supersmoother_filter
#'
#' @aliases ehlers_supersmoother_filter
ehlersSupersmootherFilter <- ehlers_supersmoother_filter

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.default <- function(
	x,
	cols,
	timePeriod = 10,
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
		C_impl_ta_SSF,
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
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ehlers_supersmoother_filter.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ehlers_supersmoother_filter.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.xts <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		ehlers_supersmoother_filter.default(
			x = x,
			timePeriod = timePeriod,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.numeric <- function(
	x,
	cols,
	timePeriod = 10,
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

	## pass to 'C' directly
	## with the input vector
	x <- .Call(
		C_impl_ta_SSF,
		as.double(x),
		as.integer(timePeriod),
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	class(x) <- NULL

	x
}

#' @usage NULL
SSF_lookback <- ehlersSupersmootherFilter_lookback <- ehlers_supersmoother_filter_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SSF_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.plotly <- function(
	x,
	cols,
	timePeriod = 10,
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
	constructed_indicator <- ehlers_supersmoother_filter(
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
					y = ~SSF,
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
					c("SSF", "idx")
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
		name = label("SSF", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases ehlers_supersmoother_filter
#'
#' @export
ehlers_supersmoother_filter.ggplot <- function(
	x,
	cols,
	timePeriod = 10,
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
	constructed_indicator <- ehlers_supersmoother_filter(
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
					y = "SSF"
				)
			),
			## outputs besides the moving
			## average itself, eg FAMA,
			## are drawn dashed
			lapply(
				setdiff(
					names(constructed_indicator),
					c("SSF", "idx")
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
		name = label("SSF", timePeriod),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
