#' @export
#' @family Momentum Indicators
#'
#' @title Kaufman Efficiency Ratio
#' @templateVar .title Kaufman Efficiency Ratio
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun kaufman_efficiency_ratio
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
kaufman_efficiency_ratio <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("kaufman_efficiency_ratio")
}

#' @export
#' @usage NULL
#' @rdname kaufman_efficiency_ratio
#'
#' @aliases kaufman_efficiency_ratio
ER <- kaufman_efficiency_ratio

#' @export
#' @usage NULL
#' @rdname kaufman_efficiency_ratio
#'
#' @aliases kaufman_efficiency_ratio
kaufmanEfficiencyRatio <- kaufman_efficiency_ratio

#' @usage NULL
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.default <- function(
	x,
	cols,
	timePeriod = 10,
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
		C_impl_ta_ER,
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
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		kaufman_efficiency_ratio.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		kaufman_efficiency_ratio.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.xts <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		kaufman_efficiency_ratio.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
ER_lookback <- kaufmanEfficiencyRatio_lookback <- kaufman_efficiency_ratio_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ER_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.numeric <- function(
	x,
	cols,
	timePeriod = 10,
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
		C_impl_ta_ER,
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
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.plotly <- function(
	x,
	cols,
	timePeriod = 10,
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
		formula.default = ~close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- kaufman_efficiency_ratio(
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
	name <- label("ER", timePeriod)

	## the ratio is a hard [0, 1]
	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(0, 1))
	)

	traces <- list(
		list(y = ~ER)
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
				"Kaufman Efficiency Ratio"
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
#' @aliases kaufman_efficiency_ratio
#'
#' @export
kaufman_efficiency_ratio.ggplot <- function(
	x,
	cols,
	timePeriod = 10,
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
		formula.default = ~close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- kaufman_efficiency_ratio(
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
	## the ratio is a hard [0, 1]
	decorators <- list(
		function(p) add_limit_gg(p, c(0, 1))
	)
	layers <- list(
		list(y = "ER")
	)
	name <- label("ER", timePeriod)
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
				"Kaufman Efficiency Ratio"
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
