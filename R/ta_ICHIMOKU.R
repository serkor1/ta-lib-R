#' @export
#' @family Overlap Studies
#'
#' @title Ichimoku Kinko Hyo
#' @templateVar .title Ichimoku Kinko Hyo
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ichimoku_kinko_hyo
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
#' @details
#' On a chart the two leading spans, and the cloud between them, are
#' drawn `kijunPeriod` bars ahead of the bar that computed them. The
#' x-axis is not extended, so the part of the cloud beyond the last
#' bar is not drawn. The returned values themselves are not shifted.
## splice:documentation:end
#'
#' @template description
#' @param tenkanPeriod ([integer]). Period of the conversion line. Defaults to `9`.
#' @param kijunPeriod ([integer]). Period of the base line, and the forward shift of the two spans. Defaults to `26`.
#' @param senkouBPeriod ([integer]). Period of the second leading span. Defaults to `52`.
#' @template returns
ichimoku_kinko_hyo <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	UseMethod("ichimoku_kinko_hyo")
}

#' @export
#' @usage NULL
#' @rdname ichimoku_kinko_hyo
#'
#' @aliases ichimoku_kinko_hyo
ICHIMOKU <- ichimoku_kinko_hyo

#' @export
#' @usage NULL
#' @rdname ichimoku_kinko_hyo
#'
#' @aliases ichimoku_kinko_hyo
ichimokuKinkoHyo <- ichimoku_kinko_hyo

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.default <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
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
		C_impl_ta_ICHIMOKU,
		constructed_series[[1]],
		constructed_series[[2]],
		as.integer(tenkanPeriod),
		as.integer(kijunPeriod),
		as.integer(senkouBPeriod),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.data.frame <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		ichimoku_kinko_hyo.default(
			x = x,
			cols = cols,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.matrix <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		ichimoku_kinko_hyo.default(
			x = x,
			cols = cols,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.xts <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		ichimoku_kinko_hyo.default(
			x = x,
			cols = cols,
			tenkanPeriod = tenkanPeriod,
			kijunPeriod = kijunPeriod,
			senkouBPeriod = senkouBPeriod,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
ICHIMOKU_lookback <- ichimokuKinkoHyo_lookback <- ichimoku_kinko_hyo_lookback <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_ICHIMOKU_lookback,
		as.integer(tenkanPeriod),
		as.integer(kijunPeriod),
		as.integer(senkouBPeriod)
	)
}

#' @usage NULL
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.plotly <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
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
	constructed_indicator <- ichimoku_kinko_hyo(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		tenkanPeriod = tenkanPeriod,
		kijunPeriod = kijunPeriod,
		senkouBPeriod = senkouBPeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	## splice:plotly-assembly:start
	## the spans are drawn kijunPeriod bars ahead of the
	## bar that computed them; the part beyond the last
	## bar falls outside the chart and is dropped
	bars <- nrow(constructed_indicator)
	constructed_indicator$SenkouSpanA <- utils::head(
		c(rep(NA, kijunPeriod), constructed_indicator$SenkouSpanA),
		bars
	)
	constructed_indicator$SenkouSpanB <- utils::head(
		c(rep(NA, kijunPeriod), constructed_indicator$SenkouSpanB),
		bars
	)

	## the cloud is green where Span A is on top and red
	## where Span B is; each colour fills from its lower
	## span up to the top of the cloud, which is zero
	## height wherever the other colour applies
	constructed_indicator$CloudTop <- pmax(
		constructed_indicator$SenkouSpanA,
		constructed_indicator$SenkouSpanB
	)

	cloud_edge <- list(
		line = list(width = 0),
		hoverinfo = "skip",
		showlegend = FALSE
	)

	name <- label("ICHIMOKU", tenkanPeriod, kijunPeriod, senkouBPeriod)
	traces <- list(
		c(list(y = ~SenkouSpanB), cloud_edge),
		c(
			list(
				y = ~CloudTop,
				fill = "tonexty",
				fillcolor = plotly::toRGB("#43A047", 0.2)
			),
			cloud_edge
		),
		c(list(y = ~SenkouSpanA), cloud_edge),
		c(
			list(
				y = ~CloudTop,
				fill = "tonexty",
				fillcolor = plotly::toRGB("#F44336", 0.2)
			),
			cloud_edge
		),
		list(
			y = ~TenkanSen,
			name = label("Tenkan", tenkanPeriod),
			line = list(color = "#2962FF")
		),
		list(
			y = ~KijunSen,
			name = label("Kijun", kijunPeriod),
			line = list(color = "#B71C1C")
		),
		list(
			y = ~SenkouSpanA,
			name = label("Span A", tenkanPeriod, kijunPeriod),
			line = list(color = "#A5D6A7")
		),
		list(
			y = ~SenkouSpanB,
			name = label("Span B", senkouBPeriod),
			line = list(color = "#EF9A9A")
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
#' @aliases ichimoku_kinko_hyo
#'
#' @export
ichimoku_kinko_hyo.ggplot <- function(
	x,
	cols,
	tenkanPeriod = 9,
	kijunPeriod = 26,
	senkouBPeriod = 52,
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
	constructed_indicator <- ichimoku_kinko_hyo(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		tenkanPeriod = tenkanPeriod,
		kijunPeriod = kijunPeriod,
		senkouBPeriod = senkouBPeriod,
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	## splice:ggplot-assembly:start
	## the spans are drawn kijunPeriod bars ahead of the
	## bar that computed them; the part beyond the last
	## bar falls outside the chart and is dropped
	bars <- nrow(constructed_indicator)
	constructed_indicator$SenkouSpanA <- utils::head(
		c(rep(NA, kijunPeriod), constructed_indicator$SenkouSpanA),
		bars
	)
	constructed_indicator$SenkouSpanB <- utils::head(
		c(rep(NA, kijunPeriod), constructed_indicator$SenkouSpanB),
		bars
	)

	## the cloud is green where Span A is on top and red
	## where Span B is; each colour fills from its lower
	## span up to the top of the cloud, which is zero
	## height wherever the other colour applies
	constructed_indicator$CloudTop <- pmax(
		constructed_indicator$SenkouSpanA,
		constructed_indicator$SenkouSpanB
	)

	name <- label("ICHIMOKU", tenkanPeriod, kijunPeriod, senkouBPeriod)
	layers <- list(
		list(
			geom = "ribbon",
			y_upper = "CloudTop",
			y_lower = "SenkouSpanB",
			color = "#43A047",
			alpha = 0.2
		),
		list(
			geom = "ribbon",
			y_upper = "CloudTop",
			y_lower = "SenkouSpanA",
			color = "#F44336",
			alpha = 0.2
		),
		list(
			y = "TenkanSen",
			name = label("Tenkan", tenkanPeriod),
			color = "#2962FF"
		),
		list(
			y = "KijunSen",
			name = label("Kijun", kijunPeriod),
			color = "#B71C1C"
		),
		list(
			y = "SenkouSpanA",
			name = label("Span A", tenkanPeriod, kijunPeriod),
			color = "#A5D6A7"
		),
		list(
			y = "SenkouSpanB",
			name = label("Span B", senkouBPeriod),
			color = "#EF9A9A"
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
