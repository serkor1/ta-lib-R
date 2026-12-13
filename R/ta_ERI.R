#' @export
#' @family Momentum Indicators
#'
#' @title Elder Ray Index (Bull Power / Bear Power)
#' @templateVar .title Elder Ray Index (Bull Power / Bear Power)
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun elder_ray_index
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
#'
#' @template returns
elder_ray_index <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("elder_ray_index")
}

#' @export
#' @usage NULL
#' @rdname elder_ray_index
#'
#' @aliases elder_ray_index
ERI <- elder_ray_index

#' @export
#' @usage NULL
#' @rdname elder_ray_index
#'
#' @aliases elder_ray_index
elderRayIndex <- elder_ray_index

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.default <- function(
	x,
	cols,
	timePeriod = 13,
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
		C_impl_ta_ERI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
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
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.data.frame <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		elder_ray_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.matrix <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		elder_ray_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.xts <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		elder_ray_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
ERI_lookback <- elderRayIndex_lookback <- elder_ray_index_lookback <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ERI_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.plotly <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	## splice:optional-plotly:start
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
	constructed_indicator <- elder_ray_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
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
	name <- label("ERI", timePeriod)

	## bull power is typically above 0
	## and bear power typically below it
	traces <- list(
		plotly_line(0),
		list(
			y = ~BullPower,
			name = label("BullPower", timePeriod),
			line = list(color = .chart_variables$bullish_body)
		),
		list(
			y = ~BearPower,
			name = label("BearPower", timePeriod),
			line = list(color = .chart_variables$bearish_body)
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
				"Elder Ray Index (Bull Power / Bear Power)"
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
#' @aliases elder_ray_index
#'
#' @export
elder_ray_index.ggplot <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	title,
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
	constructed_indicator <- elder_ray_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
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
	## bull power is typically above 0
	## and bear power typically below it
	layers <- list(
		ggplot_line(0),
		list(
			y = "BullPower",
			name = label("BullPower", timePeriod),
			color = .chart_variables$bullish_body
		),
		list(
			y = "BearPower",
			name = label("BearPower", timePeriod),
			color = .chart_variables$bearish_body
		)
	)
	name <- label("ERI", timePeriod)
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
				"Elder Ray Index (Bull Power / Bear Power)"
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
