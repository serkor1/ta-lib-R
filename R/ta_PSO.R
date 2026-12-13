#' @export
#' @family Momentum Indicators
#'
#' @title Premier Stochastic Oscillator
#' @templateVar .title Premier Stochastic Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun premier_stochastic_oscillator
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
#' @param fastKPeriod ([integer]). Time period for building the Fast-K line. Defaults to `8`.
#' @param emaPeriod ([integer]). Period of each of the two smoothing passes. Defaults to `5`.
#' @template returns
premier_stochastic_oscillator <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	UseMethod("premier_stochastic_oscillator")
}

#' @export
#' @usage NULL
#' @rdname premier_stochastic_oscillator
#'
#' @aliases premier_stochastic_oscillator
PSO <- premier_stochastic_oscillator

#' @export
#' @usage NULL
#' @rdname premier_stochastic_oscillator
#'
#' @aliases premier_stochastic_oscillator
premierStochasticOscillator <- premier_stochastic_oscillator

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.default <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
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
		C_impl_ta_PSO,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(fastKPeriod),
		as.integer(emaPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.data.frame <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		premier_stochastic_oscillator.default(
			x = x,
			cols = cols,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.matrix <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		premier_stochastic_oscillator.default(
			x = x,
			cols = cols,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.xts <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		premier_stochastic_oscillator.default(
			x = x,
			cols = cols,
			fastKPeriod = fastKPeriod,
			emaPeriod = emaPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
PSO_lookback <- premierStochasticOscillator_lookback <- premier_stochastic_oscillator_lookback <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PSO_lookback,
		as.integer(fastKPeriod),
		as.integer(emaPeriod)
	)
}

#' @usage NULL
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.plotly <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	inner_bound = 0.2,
	outer_bound = 0.9,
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
	constructed_indicator <- premier_stochastic_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastKPeriod = fastKPeriod,
		emaPeriod = emaPeriod,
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
	name <- label("PSO", fastKPeriod, emaPeriod)

	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(-1, 1))
	)

	## the levels are symmetric around zero
	traces <- list(
		plotly_line(-outer_bound),
		plotly_line(-inner_bound),
		plotly_line(inner_bound),
		plotly_line(outer_bound),
		list(y = ~PSO)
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
				"Premier Stochastic Oscillator"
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
#' @aliases premier_stochastic_oscillator
#'
#' @export
premier_stochastic_oscillator.ggplot <- function(
	x,
	cols,
	fastKPeriod = 8,
	emaPeriod = 5,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	inner_bound = 0.2,
	outer_bound = 0.9,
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
	constructed_indicator <- premier_stochastic_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastKPeriod = fastKPeriod,
		emaPeriod = emaPeriod,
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
		function(p) add_limit_gg(p, c(-1, 1))
	)
	## the levels are symmetric around zero
	layers <- list(
		ggplot_line(-outer_bound),
		ggplot_line(-inner_bound),
		ggplot_line(inner_bound),
		ggplot_line(outer_bound),
		list(y = "PSO")
	)
	name <- label("PSO", fastKPeriod, emaPeriod)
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
				"Premier Stochastic Oscillator"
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
