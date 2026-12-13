#' @export
#' @family Volatility Indicators
#'
#' @title Rogers-Satchell Volatility
#' @templateVar .title Rogers-Satchell Volatility
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun rogers_satchell_volatility
#' @templateVar .family Volatility Indicators
#' @templateVar .formula ~open + high + low + close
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
#' @param annualization ([double]). Periods per year; 1 leaves the per-bar figure. Defaults to `252`.
#' @template returns
rogers_satchell_volatility <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	UseMethod("rogers_satchell_volatility")
}

#' @export
#' @usage NULL
#' @rdname rogers_satchell_volatility
#'
#' @aliases rogers_satchell_volatility
ROGERSSATCHELL <- rogers_satchell_volatility

#' @export
#' @usage NULL
#' @rdname rogers_satchell_volatility
#'
#' @aliases rogers_satchell_volatility
rogersSatchellVolatility <- rogers_satchell_volatility

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.default <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_ROGERSSATCHELL,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(timePeriod),
		as.double(annualization),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		rogers_satchell_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		rogers_satchell_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.xts <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		rogers_satchell_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			annualization = annualization,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
ROGERSSATCHELL_lookback <- rogersSatchellVolatility_lookback <- rogers_satchell_volatility_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ROGERSSATCHELL_lookback,
		as.integer(timePeriod),
		as.double(annualization)
	)
}

#' @usage NULL
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.plotly <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- rogers_satchell_volatility(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		annualization = annualization,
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
	name <- label("ROGERSSATCHELL", timePeriod, annualization)

	traces <- list(
		list(y = ~ROGERSSATCHELL)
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
				"Rogers-Satchell Volatility"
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
#' @aliases rogers_satchell_volatility
#'
#' @export
rogers_satchell_volatility.ggplot <- function(
	x,
	cols,
	timePeriod = 10,
	annualization = 252,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- rogers_satchell_volatility(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		annualization = annualization,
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
		list(y = "ROGERSSATCHELL")
	)
	name <- label("ROGERSSATCHELL", timePeriod, annualization)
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
				"Rogers-Satchell Volatility"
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
