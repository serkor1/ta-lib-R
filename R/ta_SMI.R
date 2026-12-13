#' @export
#' @family Momentum Indicators
#'
#' @title Stochastic Momentum Index
#' @templateVar .title Stochastic Momentum Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun stochastic_momentum_index
#' @templateVar .family Momentum Indicators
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
#' @param fastPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `2`.
#' @param slowPeriod ([integer]). Period of the first smoothing, applied to the raw momentum. Defaults to `25`.
#' @param signalPeriod ([integer]). Smoothing for the signal line (period length). Defaults to `9`.
#' @template returns
stochastic_momentum_index <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	UseMethod("stochastic_momentum_index")
}

#' @export
#' @usage NULL
#' @rdname stochastic_momentum_index
#'
#' @aliases stochastic_momentum_index
SMI <- stochastic_momentum_index

#' @export
#' @usage NULL
#' @rdname stochastic_momentum_index
#'
#' @aliases stochastic_momentum_index
stochasticMomentumIndex <- stochastic_momentum_index

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.default <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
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
		C_impl_ta_SMI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.data.frame <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		stochastic_momentum_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.matrix <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		stochastic_momentum_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.xts <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		stochastic_momentum_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			signalPeriod = signalPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
SMI_lookback <- stochasticMomentumIndex_lookback <- stochastic_momentum_index_lookback <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SMI_lookback,
		as.integer(timePeriod),
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(signalPeriod)
	)
}

#' @usage NULL
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.plotly <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = -40,
	upper_bound = 40,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- stochastic_momentum_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
		signalPeriod = signalPeriod,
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
	name <- label("SMI")

	traces <- list(
		plotly_line(lower_bound),
		plotly_line(0),
		plotly_line(upper_bound),
		list(
			y = ~SMI,
			name = label("SMI", timePeriod, fastPeriod, slowPeriod)
		),
		list(
			y = ~SMISignal,
			name = label("Signal", signalPeriod),
			line = list(dash = "dash")
		)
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
				"Stochastic Momentum Index"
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
#' @aliases stochastic_momentum_index
#'
#' @export
stochastic_momentum_index.ggplot <- function(
	x,
	cols,
	timePeriod = 13,
	fastPeriod = 2,
	slowPeriod = 25,
	signalPeriod = 9,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = -40,
	upper_bound = 40,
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
	constructed_indicator <- stochastic_momentum_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
		signalPeriod = signalPeriod,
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
	layers <- list(
		ggplot_line(lower_bound),
		ggplot_line(0),
		ggplot_line(upper_bound),
		list(
			y = "SMI",
			name = label("SMI", timePeriod, fastPeriod, slowPeriod)
		),
		list(
			y = "SMISignal",
			name = label("Signal", signalPeriod),
			dash = TRUE
		)
	)
	name <- label("SMI")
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
				"Stochastic Momentum Index"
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
