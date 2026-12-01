#' @export
#' @family Momentum Indicators
#'
#' @title Connors Relative Strength Index
#' @templateVar .title Connors Relative Strength Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun connors_relative_strength_index
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param streakPeriod ([integer]). Time period of the RSI of the up/down streak. Defaults to `2`.
#' @param rankPeriod ([integer]). Number of previous one-bar returns the current one is ranked against. Defaults to `100`.
#' @template returns
connors_relative_strength_index <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	UseMethod("connors_relative_strength_index")
}

#' @export
#' @usage NULL
#' @rdname connors_relative_strength_index
#'
#' @aliases connors_relative_strength_index
CRSI <- connors_relative_strength_index

#' @export
#' @usage NULL
#' @rdname connors_relative_strength_index
#'
#' @aliases connors_relative_strength_index
connorsRelativeStrengthIndex <- connors_relative_strength_index

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.default <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		constructed_series[[1]],
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.data.frame <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.matrix <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.xts <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		connors_relative_strength_index.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			streakPeriod = streakPeriod,
			rankPeriod = rankPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
CRSI_lookback <- connorsRelativeStrengthIndex_lookback <- connors_relative_strength_index_lookback <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CRSI_lookback,
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod)
	)
}

#' @usage NULL
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.numeric <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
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
		C_impl_ta_CRSI,
		as.double(x),
		as.integer(timePeriod),
		as.integer(streakPeriod),
		as.integer(rankPeriod),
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
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.plotly <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	lower_bound = 10,
	upper_bound = 90,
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
	constructed_indicator <- connors_relative_strength_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		streakPeriod = streakPeriod,
		rankPeriod = rankPeriod,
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
	name <- label("CRSI", timePeriod, streakPeriod, rankPeriod)

	decorators <- list(
		function(p) add_limit_ly(p, y_range = c(0, 100))
	)

	traces <- list(
		plotly_line(lower_bound),
		plotly_line(upper_bound),
		list(y = ~CRSI)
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
				"Connors Relative Strength Index"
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
#' @aliases connors_relative_strength_index
#'
#' @export
connors_relative_strength_index.ggplot <- function(
	x,
	cols,
	timePeriod = 3,
	streakPeriod = 2,
	rankPeriod = 100,
	na.bridge = FALSE,
	title,
	## splice:optional-ggplot:start
	lower_bound = 10,
	upper_bound = 90,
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
	constructed_indicator <- connors_relative_strength_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		streakPeriod = streakPeriod,
		rankPeriod = rankPeriod,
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
		list(y = "CRSI")
	)
	name <- label("CRSI", timePeriod, streakPeriod, rankPeriod)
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
				"Connors Relative Strength Index"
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
