#' @export
#' @family Volatility Indicators
#'
#' @title Bollinger Bands %B
#' @templateVar .title Bollinger Bands %B
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun bollinger_bands_percent_b
#' @templateVar .family Volatility Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param deviationsUp ([double]). Deviation multiplier for upper band. Defaults to `2`.
#' @param deviationsDown ([double]). Deviation multiplier for lower band. Defaults to `2`.
#' @param maType ([integer]). Type of Moving Average. Defaults to `0` ([SMA]). Can also be passed as talib::SMA.
#' @template returns
bollinger_bands_percent_b <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	UseMethod("bollinger_bands_percent_b")
}

#' @export
#' @usage NULL
#' @rdname bollinger_bands_percent_b
#'
#' @aliases bollinger_bands_percent_b
PERCENTB <- bollinger_bands_percent_b

#' @export
#' @usage NULL
#' @rdname bollinger_bands_percent_b
#'
#' @aliases bollinger_bands_percent_b
bollingerBandsPercentB <- bollinger_bands_percent_b

#' @usage NULL
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.default <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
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
		C_impl_ta_PERCENTB,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		bollinger_bands_percent_b.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		bollinger_bands_percent_b.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.xts <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		bollinger_bands_percent_b.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			deviationsUp = deviationsUp,
			deviationsDown = deviationsDown,
			maType = maType,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
PERCENTB_lookback <- bollingerBandsPercentB_lookback <- bollinger_bands_percent_b_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_PERCENTB_lookback,
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType)
	)
}

#' @usage NULL
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.numeric <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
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
		C_impl_ta_PERCENTB,
		as.double(x),
		as.integer(timePeriod),
		as.double(deviationsUp),
		as.double(deviationsDown),
		as.maType(maType),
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
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.plotly <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = 0.2,
	upper_bound = 0.8,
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
	constructed_indicator <- bollinger_bands_percent_b(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		deviationsUp = deviationsUp,
		deviationsDown = deviationsDown,
		maType = maType,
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
	name <- label(
		"PERCENTB",
		timePeriod,
		deviationsUp,
		deviationsDown,
		mapMaType(maType)
	)

	## 0 and 1 are the lower and upper band, 0.5 the
	## middle band; the axis stays free as price
	## routinely closes outside the bands
	traces <- list(
		plotly_line(0),
		plotly_line(lower_bound),
		plotly_line(0.5),
		plotly_line(upper_bound),
		plotly_line(1),
		list(y = ~PERCENTB)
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
				"Bollinger Bands %B"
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
#' @aliases bollinger_bands_percent_b
#'
#' @export
bollinger_bands_percent_b.ggplot <- function(
	x,
	cols,
	timePeriod = 20,
	deviationsUp = 2,
	deviationsDown = 2,
	maType = 0,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = 0.2,
	upper_bound = 0.8,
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
	constructed_indicator <- bollinger_bands_percent_b(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		deviationsUp = deviationsUp,
		deviationsDown = deviationsDown,
		maType = maType,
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
	## 0 and 1 are the lower and upper band, 0.5 the
	## middle band; the axis stays free as price
	## routinely closes outside the bands
	layers <- list(
		ggplot_line(0),
		ggplot_line(lower_bound),
		ggplot_line(0.5),
		ggplot_line(upper_bound),
		ggplot_line(1),
		list(y = "PERCENTB")
	)
	name <- label(
		"PERCENTB",
		timePeriod,
		deviationsUp,
		deviationsDown,
		mapMaType(maType)
	)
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
				"Bollinger Bands %B"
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
