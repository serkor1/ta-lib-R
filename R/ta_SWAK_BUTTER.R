#' @export
#' @family Overlap Studies
#'
#' @title Swiss Army Knife - Butterworth Filter
#' @templateVar .title Swiss Army Knife - Butterworth Filter
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun swiss_army_knife_butterworth_filter
#' @templateVar .family Overlap Studies
#' @templateVar .formula ~close
#'
## splice:documentation:start
## splice:documentation:end
#'
#' @template description
#'
#' @template returns
swiss_army_knife_butterworth_filter <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	UseMethod("swiss_army_knife_butterworth_filter")
}

#' @export
#' @usage NULL
#' @rdname swiss_army_knife_butterworth_filter
#'
#' @aliases swiss_army_knife_butterworth_filter
SWAK_BUTTER <- swiss_army_knife_butterworth_filter

#' @export
#' @usage NULL
#' @rdname swiss_army_knife_butterworth_filter
#'
#' @aliases swiss_army_knife_butterworth_filter
swissArmyKnifeButterworthFilter <- swiss_army_knife_butterworth_filter

#' @usage NULL
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.default <- function(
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
		formula.default = ~close,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_SWAK_BUTTER,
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
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.data.frame <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		swiss_army_knife_butterworth_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.matrix <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		swiss_army_knife_butterworth_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.xts <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		swiss_army_knife_butterworth_filter.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
SWAK_BUTTER_lookback <- swissArmyKnifeButterworthFilter_lookback <- swiss_army_knife_butterworth_filter_lookback <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SWAK_BUTTER_lookback,
		as.integer(timePeriod)
	)
}

#' @usage NULL
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.numeric <- function(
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
		C_impl_ta_SWAK_BUTTER,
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
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.plotly <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
	## splice:optional-plotly:start
	## splice:optional-plotly:end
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
	constructed_indicator <- swiss_army_knife_butterworth_filter(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	traces <- lapply(
		setdiff(colnames(constructed_indicator), "idx"),
		function(col) {
			list(
				y = stats::as.formula(
					paste0("~", col)
				)
			)
		}
	)
	name <- label("SWAK_BUTTER", timePeriod)
	## splice:plotly-assembly:end

	state <- .chart_state()
	plotly_object <- build_plotly(
		init = state[["main"]],
		traces = traces,
		decorators = list(),
		name = get0(
			x = "name",
			ifnotfound = NULL
		),
		data = constructed_indicator
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases swiss_army_knife_butterworth_filter
#'
#' @export
swiss_army_knife_butterworth_filter.ggplot <- function(
	x,
	cols,
	timePeriod = 20,
	na.bridge = FALSE,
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
	constructed_indicator <- swiss_army_knife_butterworth_filter(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	layers <- lapply(
		setdiff(colnames(constructed_indicator), "idx"),
		function(col) list(y = col)
	)
	name <- label("SWAK_BUTTER", timePeriod)
	## splice:ggplot-assembly:end

	state <- .chart_state()
	ggplot_object <- build_ggplot(
		init = state[["main"]],
		layers = layers,
		decorators = list(),
		name = get0(
			x = "name",
			ifnotfound = NULL
		),
		data = constructed_indicator
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
