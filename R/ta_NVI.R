#' @export
#' @family Volume Indicators
#'
#' @title Negative Volume Index
#' @templateVar .title Negative Volume Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun negative_volume_index
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~close + volume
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
negative_volume_index <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("negative_volume_index")
}

#' @export
#' @usage NULL
#' @rdname negative_volume_index
#'
#' @aliases negative_volume_index
NVI <- negative_volume_index

#' @export
#' @usage NULL
#' @rdname negative_volume_index
#'
#' @aliases negative_volume_index
negativeVolumeIndex <- negative_volume_index

#' @usage NULL
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.default <- function(
	x,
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
		formula = cols,
		formula.default = ~ close + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_NVI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		negative_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		negative_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		negative_volume_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
NVI_lookback <- negativeVolumeIndex_lookback <- negative_volume_index_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_NVI_lookback
	)
}

#' @usage NULL
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.plotly <- function(
	x,
	cols,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	signalPeriod = 255,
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
		formula.default = ~ close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- negative_volume_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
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
	## the long-term EMA of the index is
	## its signal line; bridging keeps leading
	## NAs from poisoning the recursion
	constructed_indicator$Signal <- exponential_moving_average(
		constructed_indicator[[values_to_extract]],
		timePeriod = signalPeriod,
		na.bridge = TRUE
	)
	traces <- list(
		list(
			y = stats::as.formula(
				paste0("~", values_to_extract)
			),
			name = label("NVI")
		),
		list(
			y = ~Signal,
			name = label("Signal", signalPeriod, "EMA"),
			line = list(dash = "dash")
		)
	)
	name <- label("NVI")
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
				"Negative Volume Index"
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
#' @aliases negative_volume_index
#'
#' @export
negative_volume_index.ggplot <- function(
	x,
	cols,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	signalPeriod = 255,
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
		formula.default = ~ close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- negative_volume_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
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
	## the long-term EMA of the index is
	## its signal line; bridging keeps leading
	## NAs from poisoning the recursion
	constructed_indicator$Signal <- exponential_moving_average(
		constructed_indicator[[values_to_extract]],
		timePeriod = signalPeriod,
		na.bridge = TRUE
	)
	layers <- list(
		list(
			y = values_to_extract,
			name = label("NVI")
		),
		list(
			y = "Signal",
			name = label("Signal", signalPeriod, "EMA"),
			dash = TRUE
		)
	)
	name <- label("NVI")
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
				"Negative Volume Index"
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
