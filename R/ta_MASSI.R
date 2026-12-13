#' @export
#' @family Volatility Indicators
#'
#' @title Mass Index
#' @templateVar .title Mass Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun mass_index
#' @templateVar .family Volatility Indicators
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
#' @param fastPeriod ([integer]). Period of both exponential averages of the high-low range. Defaults to `9`.
#' @param slowPeriod ([integer]). Number of bars the ratio is summed over. Defaults to `25`.
#' @template returns
mass_index <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	UseMethod("mass_index")
}

#' @export
#' @usage NULL
#' @rdname mass_index
#'
#' @aliases mass_index
MASSI <- mass_index

#' @export
#' @usage NULL
#' @rdname mass_index
#'
#' @aliases mass_index
massIndex <- mass_index

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.default <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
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
		C_impl_ta_MASSI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(fastPeriod),
		as.integer(slowPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.data.frame <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		mass_index.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.matrix <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		mass_index.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.xts <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		mass_index.default(
			x = x,
			cols = cols,
			fastPeriod = fastPeriod,
			slowPeriod = slowPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
MASSI_lookback <- massIndex_lookback <- mass_index_lookback <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MASSI_lookback,
		as.integer(fastPeriod),
		as.integer(slowPeriod)
	)
}

#' @usage NULL
#' @aliases mass_index
#'
#' @export
mass_index.plotly <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = 26.5,
	upper_bound = 27,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- mass_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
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
	name <- label("MASSI", fastPeriod, slowPeriod)

	## the reversal bulge rises above the
	## upper bound and falls back below the lower
	traces <- list(
		plotly_line(lower_bound),
		plotly_line(upper_bound),
		list(y = ~MASSI)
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
				"Mass Index"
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
#' @aliases mass_index
#'
#' @export
mass_index.ggplot <- function(
	x,
	cols,
	fastPeriod = 9,
	slowPeriod = 25,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = 26.5,
	upper_bound = 27,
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
	constructed_indicator <- mass_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		fastPeriod = fastPeriod,
		slowPeriod = slowPeriod,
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
	## the reversal bulge rises above the
	## upper bound and falls back below the lower
	layers <- list(
		ggplot_line(lower_bound),
		ggplot_line(upper_bound),
		list(y = "MASSI")
	)
	name <- label("MASSI", fastPeriod, slowPeriod)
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
				"Mass Index"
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
