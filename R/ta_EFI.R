#' @export
#' @family Volume Indicators
#'
#' @title Elder's Force Index
#' @templateVar .title Elder's Force Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun elders_force_index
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
elders_force_index <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("elders_force_index")
}

#' @export
#' @usage NULL
#' @rdname elders_force_index
#'
#' @aliases elders_force_index
EFI <- elders_force_index

#' @export
#' @usage NULL
#' @rdname elders_force_index
#'
#' @aliases elders_force_index
eldersForceIndex <- elders_force_index

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.default <- function(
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
		formula.default = ~ close + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_EFI,
		constructed_series[[1]],
		constructed_series[[2]],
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
#' @aliases elders_force_index
#'
#' @export
elders_force_index.data.frame <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		elders_force_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.matrix <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		elders_force_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.xts <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		elders_force_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
EFI_lookback <- eldersForceIndex_lookback <- elders_force_index_lookback <- function(
	x,
	cols,
	timePeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_EFI_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases elders_force_index
#'
#' @export
elders_force_index.plotly <- function(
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
		formula.default = ~ close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- elders_force_index(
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
	name <- label("EFI", timePeriod)

	traces <- list(
		plotly_line(0),
		list(y = ~EFI)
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
				"Elder's Force Index"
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
#' @aliases elders_force_index
#'
#' @export
elders_force_index.ggplot <- function(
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
		formula.default = ~ close + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- elders_force_index(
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
	layers <- list(
		ggplot_line(0),
		list(y = "EFI")
	)
	name <- label("EFI", timePeriod)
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
				"Elder's Force Index"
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
