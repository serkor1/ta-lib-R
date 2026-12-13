#' @export
#' @family Momentum Indicators
#'
#' @title Ultimate Oscillator
#' @templateVar .title Ultimate Oscillator
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ultimate_oscillator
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
#' @param firstPeriod ([integer]). Number of bars for 1st period. Defaults to `7`.
#' @param secondPeriod ([integer]). Number of bars for 2nd period. Defaults to `14`.
#' @param thirdPeriod ([integer]). Number of bars for 3rd period. Defaults to `28`.
#' @template returns
ultimate_oscillator <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	UseMethod("ultimate_oscillator")
}

#' @export
#' @usage NULL
#' @rdname ultimate_oscillator
#'
#' @aliases ultimate_oscillator
ULTOSC <- ultimate_oscillator

#' @export
#' @usage NULL
#' @rdname ultimate_oscillator
#'
#' @aliases ultimate_oscillator
ultimateOscillator <- ultimate_oscillator

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.default <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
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
		C_impl_ta_ULTOSC,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(firstPeriod),
		as.integer(secondPeriod),
		as.integer(thirdPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.data.frame <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ultimate_oscillator.default(
			x = x,
			cols = cols,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.matrix <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ultimate_oscillator.default(
			x = x,
			cols = cols,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.xts <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		ultimate_oscillator.default(
			x = x,
			cols = cols,
			firstPeriod = firstPeriod,
			secondPeriod = secondPeriod,
			thirdPeriod = thirdPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
ULTOSC_lookback <- ultimateOscillator_lookback <- ultimate_oscillator_lookback <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ULTOSC_lookback,
		as.integer(firstPeriod),
		as.integer(secondPeriod),
		as.integer(thirdPeriod)
	)
}

#' @usage NULL
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.plotly <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- ultimate_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		firstPeriod = firstPeriod,
		secondPeriod = secondPeriod,
		thirdPeriod = thirdPeriod,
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
	name <- label("ULTOSC", firstPeriod, secondPeriod, thirdPeriod)

	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(0, 100))
	)

	traces <- list(
		plotly_line(lower_bound),
		plotly_line(upper_bound),
		list(y = ~ULTOSC)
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
				"Ultimate Oscillator"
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
#' @aliases ultimate_oscillator
#'
#' @export
ultimate_oscillator.ggplot <- function(
	x,
	cols,
	firstPeriod = 7,
	secondPeriod = 14,
	thirdPeriod = 28,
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
		formula.default = ~ high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- ultimate_oscillator(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		firstPeriod = firstPeriod,
		secondPeriod = secondPeriod,
		thirdPeriod = thirdPeriod,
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
	layers <- list(
		ggplot_line(lower_bound),
		ggplot_line(upper_bound),
		list(y = "ULTOSC")
	)
	name <- label("ULTOSC", firstPeriod, secondPeriod, thirdPeriod)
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
				"Ultimate Oscillator"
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
