#' @export
#' @family Momentum Indicators
#'
#' @title Coppock Curve
#' @templateVar .title Coppock Curve
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun coppock_curve
#' @templateVar .family Momentum Indicators
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#' @param wmaPeriod ([integer]). Smoothing period for the ROC sum. Defaults to `10`.
#' @param roc1Period ([integer]). Short rate-of-change period. Defaults to `11`.
#' @param roc2Period ([integer]). Long rate-of-change period. Defaults to `14`.
#' @template returns
coppock_curve <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	UseMethod("coppock_curve")
}

#' @export
#' @usage NULL
#' @rdname coppock_curve
#'
#' @aliases coppock_curve
COPPOCK <- coppock_curve

#' @export
#' @usage NULL
#' @rdname coppock_curve
#'
#' @aliases coppock_curve
coppockCurve <- coppock_curve

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.default <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
		C_impl_ta_COPPOCK,
		constructed_series[[1]],
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.data.frame <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		coppock_curve.default(
			x = x,
			cols = cols,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.matrix <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		coppock_curve.default(
			x = x,
			cols = cols,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.xts <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		coppock_curve.default(
			x = x,
			cols = cols,
			wmaPeriod = wmaPeriod,
			roc1Period = roc1Period,
			roc2Period = roc2Period,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
COPPOCK_lookback <- coppockCurve_lookback <- coppock_curve_lookback <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_COPPOCK_lookback,
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period)
	)
}

#' @usage NULL
#' @aliases coppock_curve
#'
#' @export
coppock_curve.numeric <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
		C_impl_ta_COPPOCK,
		as.double(x),
		as.integer(wmaPeriod),
		as.integer(roc1Period),
		as.integer(roc2Period),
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
#' @aliases coppock_curve
#'
#' @export
coppock_curve.plotly <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
	constructed_indicator <- coppock_curve(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		wmaPeriod = wmaPeriod,
		roc1Period = roc1Period,
		roc2Period = roc2Period,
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
	name <- label("COPPOCK", wmaPeriod, roc1Period, roc2Period)

	traces <- list(
		plotly_line(0),
		list(y = ~COPPOCK)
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
				"Coppock Curve"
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
#' @aliases coppock_curve
#'
#' @export
coppock_curve.ggplot <- function(
	x,
	cols,
	wmaPeriod = 10,
	roc1Period = 11,
	roc2Period = 14,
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
	constructed_indicator <- coppock_curve(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		wmaPeriod = wmaPeriod,
		roc1Period = roc1Period,
		roc2Period = roc2Period,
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
		list(y = "COPPOCK")
	)
	name <- label("COPPOCK", wmaPeriod, roc1Period, roc2Period)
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
				"Coppock Curve"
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
