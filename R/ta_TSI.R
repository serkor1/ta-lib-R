#' @export
#' @family Momentum Indicators
#'
#' @title True Strength Index
#' @templateVar .title True Strength Index
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun true_strength_index
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param firstSmoothingPeriod ([integer]). Period of the first smoothing, applied to the raw momentum. Defaults to `25`.
#' @param secondSmoothingPeriod ([integer]). Period of the second smoothing, applied to the first. Defaults to `13`.
#' @template returns
true_strength_index <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	UseMethod("true_strength_index")
}

#' @export
#' @usage NULL
#' @rdname true_strength_index
#'
#' @aliases true_strength_index
TSI <- true_strength_index

#' @export
#' @usage NULL
#' @rdname true_strength_index
#'
#' @aliases true_strength_index
trueStrengthIndex <- true_strength_index

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.default <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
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
		C_impl_ta_TSI,
		constructed_series[[1]],
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.data.frame <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		true_strength_index.default(
			x = x,
			cols = cols,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.matrix <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		true_strength_index.default(
			x = x,
			cols = cols,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.xts <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		true_strength_index.default(
			x = x,
			cols = cols,
			firstSmoothingPeriod = firstSmoothingPeriod,
			secondSmoothingPeriod = secondSmoothingPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
TSI_lookback <- trueStrengthIndex_lookback <- true_strength_index_lookback <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_TSI_lookback,
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod)
	)
}

#' @usage NULL
#' @aliases true_strength_index
#'
#' @export
true_strength_index.numeric <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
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
		C_impl_ta_TSI,
		as.double(x),
		as.integer(firstSmoothingPeriod),
		as.integer(secondSmoothingPeriod),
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
#' @aliases true_strength_index
#'
#' @export
true_strength_index.plotly <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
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
	constructed_indicator <- true_strength_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		firstSmoothingPeriod = firstSmoothingPeriod,
		secondSmoothingPeriod = secondSmoothingPeriod,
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
	name <- label("TSI", firstSmoothingPeriod, secondSmoothingPeriod)

	traces <- list(
		plotly_line(0),
		list(y = ~TSI)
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
				"True Strength Index"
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
#' @aliases true_strength_index
#'
#' @export
true_strength_index.ggplot <- function(
	x,
	cols,
	firstSmoothingPeriod = 25,
	secondSmoothingPeriod = 13,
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
	constructed_indicator <- true_strength_index(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		firstSmoothingPeriod = firstSmoothingPeriod,
		secondSmoothingPeriod = secondSmoothingPeriod,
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
		list(y = "TSI")
	)
	name <- label("TSI", firstSmoothingPeriod, secondSmoothingPeriod)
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
				"True Strength Index"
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
