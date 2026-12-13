#' @export
#' @family Overlap Studies
#'
#' @title Parabolic SAR
#' @templateVar .title Parabolic SAR
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun parabolic_stop_and_reverse
#' @templateVar .family Overlap Studies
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
#' @param accelerationFactor ([double]). Acceleration Factor used up to the Maximum value. Defaults to `0.02`.
#' @param afMaximum ([double]). Acceleration Factor Maximum value. Defaults to `0.2`.
#' @template returns
parabolic_stop_and_reverse <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	UseMethod("parabolic_stop_and_reverse")
}

#' @export
#' @usage NULL
#' @rdname parabolic_stop_and_reverse
#'
#' @aliases parabolic_stop_and_reverse
SAR <- parabolic_stop_and_reverse

#' @export
#' @usage NULL
#' @rdname parabolic_stop_and_reverse
#'
#' @aliases parabolic_stop_and_reverse
parabolicStopAndReverse <- parabolic_stop_and_reverse

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.default <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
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
		C_impl_ta_SAR,
		constructed_series[[1]],
		constructed_series[[2]],
		as.double(accelerationFactor),
		as.double(afMaximum),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.data.frame <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		parabolic_stop_and_reverse.default(
			x = x,
			cols = cols,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.matrix <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		parabolic_stop_and_reverse.default(
			x = x,
			cols = cols,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.xts <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		parabolic_stop_and_reverse.default(
			x = x,
			cols = cols,
			accelerationFactor = accelerationFactor,
			afMaximum = afMaximum,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
SAR_lookback <- parabolicStopAndReverse_lookback <- parabolic_stop_and_reverse_lookback <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_SAR_lookback,
		as.double(accelerationFactor),
		as.double(afMaximum)
	)
}

#' @usage NULL
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.plotly <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- parabolic_stop_and_reverse(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		accelerationFactor = accelerationFactor,
		afMaximum = afMaximum,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	## identify bullish
	## signals; the SAR sits below
	## the low while long
	computed <- seq_len(nrow(constructed_indicator)) >
		attr(constructed_indicator, "lookback")
	bull <- constructed_indicator$SAR[computed] <
		pmin(
			as.numeric(constructed_series[[1L]]),
			as.numeric(constructed_series[[2L]])
		)[computed]
	## determine colors
	##
	colors <- ifelse(
		bull,
		plotly::toRGB(.chart_variables$bullish_body, alpha = 0.8),
		plotly::toRGB(.chart_variables$bearish_body, alpha = 0.8)
	)

	## constuct chart
	## element
	name <- label("SAR", accelerationFactor, afMaximum)
	traces <- list(
		list(
			y = ~SAR,
			type = "scatter",
			mode = "markers",
			marker = list(
				symbol = "cross",
				size = 6,
				color = colors,
				line = list(
					color = "black",
					width = 0.75
				)
			)
		)
	)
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
#' @aliases parabolic_stop_and_reverse
#'
#' @export
parabolic_stop_and_reverse.ggplot <- function(
	x,
	cols,
	accelerationFactor = 0.02,
	afMaximum = 0.2,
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
		formula.default = ~ high + low,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- parabolic_stop_and_reverse(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		accelerationFactor = accelerationFactor,
		afMaximum = afMaximum,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## split the SAR by trend so each
	## side gets its own colour; the SAR
	## sits below the low while long
	bull <- constructed_indicator$SAR <
		pmin(
			as.numeric(constructed_series[[1L]]),
			as.numeric(constructed_series[[2L]])
		)
	constructed_indicator$SAR_long <- ifelse(
		bull,
		constructed_indicator$SAR,
		NA
	)
	constructed_indicator$SAR_short <- ifelse(
		bull,
		NA,
		constructed_indicator$SAR
	)

	name <- label("SAR", accelerationFactor, afMaximum)
	layers <- list(
		list(
			y = "SAR_long",
			geom = "point",
			shape = 3,
			name = paste(name, "Long"),
			color = .chart_variables$bullish_body
		),
		list(
			y = "SAR_short",
			geom = "point",
			shape = 3,
			name = paste(name, "Short"),
			color = .chart_variables$bearish_body
		)
	)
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
