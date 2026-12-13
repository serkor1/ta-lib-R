#' @export
#' @family Overlap Studies
#'
#' @title Chande Kroll Stop
#' @templateVar .title Chande Kroll Stop
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chande_kroll_stop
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
#' @param multiplier ([double]). ATR multiplier. Defaults to `1`.
#' @param stopPeriod ([integer]). Stop window. Defaults to `9`.
#' @template returns
chande_kroll_stop <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("chande_kroll_stop")
}

#' @export
#' @usage NULL
#' @rdname chande_kroll_stop
#'
#' @aliases chande_kroll_stop
CKSP <- chande_kroll_stop

#' @export
#' @usage NULL
#' @rdname chande_kroll_stop
#'
#' @aliases chande_kroll_stop
chandeKrollStop <- chande_kroll_stop

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.default <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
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
		C_impl_ta_CKSP,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(stopPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chande_kroll_stop.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chande_kroll_stop.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.xts <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		chande_kroll_stop.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			multiplier = multiplier,
			stopPeriod = stopPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
CKSP_lookback <- chandeKrollStop_lookback <- chande_kroll_stop_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CKSP_lookback,
		as.integer(timePeriod),
		as.double(multiplier),
		as.integer(stopPeriod)
	)
}

#' @usage NULL
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.plotly <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- chande_kroll_stop(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		multiplier = multiplier,
		stopPeriod = stopPeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	name <- label("CKSP", timePeriod, multiplier, stopPeriod)

	## the high stop is the stop of a
	## short position and the low stop
	## the stop of a long position
	traces <- list(
		list(
			y = ~HighStop,
			name = "HighStop",
			line = list(
				color = .chart_variables$bearish_body
			)
		),
		list(
			y = ~LowStop,
			name = "LowStop",
			line = list(
				color = .chart_variables$bullish_body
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
#' @aliases chande_kroll_stop
#'
#' @export
chande_kroll_stop.ggplot <- function(
	x,
	cols,
	timePeriod = 10,
	multiplier = 1,
	stopPeriod = 9,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- chande_kroll_stop(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		multiplier = multiplier,
		stopPeriod = stopPeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## the high stop is the stop of a
	## short position and the low stop
	## the stop of a long position; overlays
	## carry no legend title so each entry
	## shows the specification
	layers <- list(
		list(
			y = "HighStop",
			name = label("HighStop", timePeriod, multiplier, stopPeriod),
			color = .chart_variables$bearish_body
		),
		list(
			y = "LowStop",
			name = label("LowStop", timePeriod, multiplier, stopPeriod),
			color = .chart_variables$bullish_body
		)
	)
	name <- label("CKSP", timePeriod, multiplier, stopPeriod)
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
