#' @export
#' @family Volume Indicators
#'
#' @title Market Facilitation Index
#' @templateVar .title Market Facilitation Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun market_facilitation_index
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + volume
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
market_facilitation_index <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("market_facilitation_index")
}

#' @export
#' @usage NULL
#' @rdname market_facilitation_index
#'
#' @aliases market_facilitation_index
MARKETFI <- market_facilitation_index

#' @export
#' @usage NULL
#' @rdname market_facilitation_index
#'
#' @aliases market_facilitation_index
marketFacilitationIndex <- market_facilitation_index

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.default <- function(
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
		formula.default = ~ high + low + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_MARKETFI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		market_facilitation_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		market_facilitation_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		market_facilitation_index.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
MARKETFI_lookback <- marketFacilitationIndex_lookback <- market_facilitation_index_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_MARKETFI_lookback
	)
}

#' @usage NULL
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.plotly <- function(
	x,
	cols,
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
		formula.default = ~ high + low + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- market_facilitation_index(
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
	## Bill Williams' four bar states compare the MFI
	## and the volume with those of the previous bar;
	## the first bar has nothing to compare with
	facilitation_rising <- c(
		FALSE,
		diff(constructed_indicator$MARKETFI) > 0
	) %in%
		TRUE
	volume_rising <- c(
		FALSE,
		diff(constructed_series[[3]]) > 0
	) %in%
		TRUE
	constructed_indicator$facilitation_state <- c(
		"fade",
		"squat",
		"fake",
		"green"
	)[1L + volume_rising + 2L * facilitation_rising]

	name <- label("MARKETFI")

	traces <- list(
		list(
			y = ~MARKETFI,
			color = ~facilitation_state,
			colors = c(
				green = .chart_variables$bullish_body,
				fade = "saddlebrown",
				fake = "blue",
				squat = "pink"
			),
			type = "bar",
			mode = NULL,
			showlegend = FALSE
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
				"Market Facilitation Index"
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
#' @aliases market_facilitation_index
#'
#' @export
market_facilitation_index.ggplot <- function(
	x,
	cols,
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
		formula.default = ~ high + low + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- market_facilitation_index(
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
	## Bill Williams' four bar states compare the MFI
	## and the volume with those of the previous bar;
	## the first bar has nothing to compare with
	facilitation_rising <- c(
		FALSE,
		diff(constructed_indicator$MARKETFI) > 0
	) %in%
		TRUE
	volume_rising <- c(
		FALSE,
		diff(constructed_series[[3]]) > 0
	) %in%
		TRUE
	constructed_indicator$facilitation_state <- c(
		"fade",
		"squat",
		"fake",
		"green"
	)[1L + volume_rising + 2L * facilitation_rising]

	layers <- list(
		list(
			y = "MARKETFI",
			geom = "bar",
			direction = "facilitation_state",
			colors = c(
				green = .chart_variables$bullish_body,
				fade = "saddlebrown",
				fake = "blue",
				squat = "pink"
			)
		)
	)
	name <- label("MARKETFI")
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
				"Market Facilitation Index"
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
