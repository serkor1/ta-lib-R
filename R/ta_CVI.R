#' @export
#' @family Volatility Indicators
#'
#' @title Chaikin's Volatility
#' @templateVar .title Chaikin's Volatility
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun chaikins_volatility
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
#' @param rocPeriod ([integer]). Number of bars the rate of change reaches back. Defaults to `10`.
#' @template returns
chaikins_volatility <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	UseMethod("chaikins_volatility")
}

#' @export
#' @usage NULL
#' @rdname chaikins_volatility
#'
#' @aliases chaikins_volatility
CVI <- chaikins_volatility

#' @export
#' @usage NULL
#' @rdname chaikins_volatility
#'
#' @aliases chaikins_volatility
chaikinsVolatility <- chaikins_volatility

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.default <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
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
		C_impl_ta_CVI,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(timePeriod),
		as.integer(rocPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.data.frame <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		chaikins_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.matrix <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		chaikins_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.xts <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		chaikins_volatility.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			rocPeriod = rocPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
CVI_lookback <- chaikinsVolatility_lookback <- chaikins_volatility_lookback <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CVI_lookback,
		as.integer(timePeriod),
		as.integer(rocPeriod)
	)
}

#' @usage NULL
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.plotly <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- chaikins_volatility(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		rocPeriod = rocPeriod,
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
	name <- label("CVI", timePeriod, rocPeriod)

	## above 0 the high-low spread
	## widens, below 0 it contracts
	traces <- list(
		plotly_line(0),
		list(y = ~CVI)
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
				"Chaikin's Volatility"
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
#' @aliases chaikins_volatility
#'
#' @export
chaikins_volatility.ggplot <- function(
	x,
	cols,
	timePeriod = 10,
	rocPeriod = 10,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- chaikins_volatility(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		rocPeriod = rocPeriod,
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
	## above 0 the high-low spread
	## widens, below 0 it contracts
	layers <- list(
		ggplot_line(0),
		list(y = "CVI")
	)
	name <- label("CVI", timePeriod, rocPeriod)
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
				"Chaikin's Volatility"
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
