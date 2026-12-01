#' @export
#' @family Momentum Indicators
#'
#' @title Schaff Trend Cycle
#' @templateVar .title Schaff Trend Cycle
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun schaff_trend_cycle
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param fastPeriod ([integer]). Period of the fast EMA. Defaults to `23`.
#' @param slowPeriod ([integer]). Period of the slow EMA. Defaults to `50`.
#' @param cyclePeriod ([integer]). Window of both stochastic stages. Defaults to `10`.
#' @template returns
schaff_trend_cycle <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("schaff_trend_cycle")
}

#' @export
#' @usage NULL
#' @rdname schaff_trend_cycle
#'
#' @aliases schaff_trend_cycle
STC <- schaff_trend_cycle

#' @export
#' @usage NULL
#' @rdname schaff_trend_cycle
#'
#' @aliases schaff_trend_cycle
schaffTrendCycle <- schaff_trend_cycle

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.default <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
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
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_STC,
		constructed_series[[1]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.data.frame <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		schaff_trend_cycle.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.matrix <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		schaff_trend_cycle.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.xts <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		schaff_trend_cycle.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			cyclePeriod = cyclePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
STC_lookback <- schaffTrendCycle_lookback <- schaff_trend_cycle_lookback <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_STC_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod)
	)
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.numeric <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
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

	## pass the argument directly
	## to 'C'
	x <- .Call(
		C_impl_ta_STC,
		as.double(x),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(cyclePeriod),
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
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.plotly <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = 25,
	upper_bound = 75,
	## splice:optional-plotly:end
	title,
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
	constructed_indicator <- schaff_trend_cycle(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
		cyclePeriod = cyclePeriod,
		na.bridge = TRUE
	)

	## the constructed indicator
	## always returns excpected
	## columns which can be passed
	## down to add_last_values()
	values_to_extract <- colnames(constructed_indicator)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	name <- label("STC", fastPeriod, slowPeriod, cyclePeriod)

	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(0, 100))
	)

	traces <- list(
		plotly_line(lower_bound),
		plotly_line(upper_bound),
		list(y = ~STC)
	)
	## splice:plotly-assembly:end

	plotly_object <- add_last_value_ly(
		build_plotly(
			init = plotly_init(),
			traces = traces,
			decorators = get0(
				x = "decorators",
				ifnotfound = list()
			),
			name = get0(
				x = "name",
				ifnotfound = NULL
			),
			data = constructed_indicator,
			title = if (missing(title)) {
				"Schaff Trend Cycle"
			} else {
				title
			}
		),
		data = constructed_indicator[, values_to_extract, drop = FALSE],
		values_to_extract = values_to_extract,
		name = get0(x = "name", ifnotfound = NULL)
	)

	state <- .chart_state()
	state$sub <- c(state$sub, list(plotly_object))

	plotly_object
}

#' @usage NULL
#' @aliases schaff_trend_cycle
#'
#' @export
schaff_trend_cycle.ggplot <- function(
	x,
	cols,
	fastPeriod = 23,
	slowPeriod = 50,
	cyclePeriod = 10,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = 25,
	upper_bound = 75,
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
		formula.default = ~close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- schaff_trend_cycle(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
		cyclePeriod = cyclePeriod,
		na.bridge = TRUE
	)

	## the constructed indicator
	## always returns expected
	## columns which can be passed
	## down to add_last_value_gg()
	values_to_extract <- colnames(constructed_indicator)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	decorators <- list(
		function(p) add_limit_gg(p, c(0, 100))
	)
	layers <- list(
		ggplot_line(lower_bound),
		ggplot_line(upper_bound),
		list(y = "STC")
	)
	name <- label("STC", fastPeriod, slowPeriod, cyclePeriod)
	## splice:ggplot-assembly:end

	ggplot_object <- add_last_value_gg(
		build_ggplot(
			init = ggplot_init(),
			layers = layers,
			decorators = get0(
				x = "decorators",
				ifnotfound = list()
			),
			name = get0(
				x = "name",
				ifnotfound = NULL
			),
			data = constructed_indicator,
			title = if (missing(title)) {
				"Schaff Trend Cycle"
			} else {
				title
			}
		),
		data = constructed_indicator[, values_to_extract, drop = FALSE],
		values_to_extract = values_to_extract,
		name = get0(x = "name", ifnotfound = NULL)
	)

	state <- .chart_state()
	state$sub <- c(state$sub, list(ggplot_object))

	ggplot_object
}
