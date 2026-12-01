#' @export
#' @family Volume Indicators
#'
#' @title Relative Volume
#' @templateVar .title Relative Volume
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun relative_volume
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~volume
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
relative_volume <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("relative_volume")
}

#' @export
#' @usage NULL
#' @rdname relative_volume
#'
#' @aliases relative_volume
RVOL <- relative_volume

#' @export
#' @usage NULL
#' @rdname relative_volume
#'
#' @aliases relative_volume
relativeVolume <- relative_volume

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.default <- function(
	x,
	cols,
	timePeriod = 20,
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
		formula.default = ~volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_RVOL,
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
#' @aliases relative_volume
#'
#' @export
relative_volume.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volume.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volume.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.xts <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		relative_volume.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
RVOL_lookback <- relativeVolume_lookback <- relative_volume_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RVOL_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases relative_volume
#'
#' @export
relative_volume.numeric <- function(
	x,
	cols,
	timePeriod = 20,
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
		C_impl_ta_RVOL,
		as.double(x),
		as.integer(timePeriod),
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
#' @aliases relative_volume
#'
#' @export
relative_volume.plotly <- function(
	x,
	cols,
	timePeriod = 20,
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
		formula.default = ~volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- relative_volume(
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
	## an all-zero-volume window gives +/-Inf or NaN,
	## which has nothing to plot and breaks autoscaling
	constructed_indicator$RVOL[!is.finite(constructed_indicator$RVOL)] <- NA

	## bars below the 1.0 baseline traded
	## less than their recent average
	constructed_indicator$direction <- (constructed_indicator$RVOL < 1) %in%
		TRUE

	name <- label("RVOL", timePeriod)

	traces <- list(
		list(
			y = ~RVOL,
			color = ~direction,
			colors = c(
				"FALSE" = .chart_variables$bullish_body,
				"TRUE" = .chart_variables$bearish_body
			),
			type = "bar",
			mode = NULL,
			showlegend = FALSE
		),
		plotly_line(1)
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
				"Relative Volume"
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
#' @aliases relative_volume
#'
#' @export
relative_volume.ggplot <- function(
	x,
	cols,
	timePeriod = 20,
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
		formula.default = ~volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- relative_volume(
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
	## an all-zero-volume window gives +/-Inf or NaN,
	## which has nothing to plot and breaks autoscaling
	constructed_indicator$RVOL[!is.finite(constructed_indicator$RVOL)] <- NA

	## bars below the 1.0 baseline traded
	## less than their recent average
	constructed_indicator$direction <- (constructed_indicator$RVOL < 1) %in%
		TRUE

	layers <- list(
		list(
			y = "RVOL",
			geom = "bar",
			direction = "direction",
			colors = c(
				.chart_variables$bullish_body,
				.chart_variables$bearish_body
			)
		),
		ggplot_line(1)
	)
	name <- label("RVOL", timePeriod)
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
				"Relative Volume"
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
