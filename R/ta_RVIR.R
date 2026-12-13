#' @export
#' @family Volatility Indicators
#'
#' @title Relative Volatility Index, refined high/low form
#' @templateVar .title Relative Volatility Index, refined high/low form
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun relative_volatility_index_refined_high_low_form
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
#' @param stddevPeriod ([integer]). Time period of the standard deviation. Defaults to `10`.
#' @template returns
relative_volatility_index_refined_high_low_form <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("relative_volatility_index_refined_high_low_form")
}

#' @export
#' @usage NULL
#' @rdname relative_volatility_index_refined_high_low_form
#'
#' @aliases relative_volatility_index_refined_high_low_form
RVIR <- relative_volatility_index_refined_high_low_form

#' @export
#' @usage NULL
#' @rdname relative_volatility_index_refined_high_low_form
#'
#' @aliases relative_volatility_index_refined_high_low_form
relativeVolatilityIndexRefinedHighLowForm <- relative_volatility_index_refined_high_low_form

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.default <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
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
		C_impl_ta_RVIR,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(stddevPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.data.frame <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.matrix <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.xts <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		relative_volatility_index_refined_high_low_form.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			stddevPeriod = stddevPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
RVIR_lookback <- relativeVolatilityIndexRefinedHighLowForm_lookback <- relative_volatility_index_refined_high_low_form_lookback <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_RVIR_lookback,
		as.integer(timePeriod),
		as.integer(stddevPeriod)
	)
}

#' @usage NULL
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.plotly <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = 30,
	upper_bound = 70,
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
	constructed_indicator <- relative_volatility_index_refined_high_low_form(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		stddevPeriod = stddevPeriod,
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
	name <- label("RVIR", timePeriod, stddevPeriod)

	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(0, 100))
	)

	## 50 divides upside from downside volatility
	traces <- list(
		plotly_line(lower_bound),
		plotly_line(50),
		plotly_line(upper_bound),
		list(y = ~RVIR)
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
				"Relative Volatility Index, refined high/low form"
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
#' @aliases relative_volatility_index_refined_high_low_form
#'
#' @export
relative_volatility_index_refined_high_low_form.ggplot <- function(
	x,
	cols,
	timePeriod = 14,
	stddevPeriod = 10,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = 30,
	upper_bound = 70,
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
	constructed_indicator <- relative_volatility_index_refined_high_low_form(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		stddevPeriod = stddevPeriod,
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
		function(p) add_limit_gg(p, c(0, 100))
	)
	## 50 divides upside from downside volatility
	layers <- list(
		ggplot_line(lower_bound),
		ggplot_line(50),
		ggplot_line(upper_bound),
		list(y = "RVIR")
	)
	name <- label("RVIR", timePeriod, stddevPeriod)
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
				"Relative Volatility Index, refined high/low form"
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
