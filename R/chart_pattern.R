## script - candlestick pattern markers
## adds markers and labels to charts
## for detected candlestick patterns

## ---- marker placement ----

## one marker per pattern bar: bullish patterns below the low,
## bearish and neutral patterns above the high. Neutral patterns
## carry no bull/bear call, so the sign of their output is ignored
pattern_markers <- function(
	x,
	high,
	low,
	pattern_name,
	agnostic
) {
	signal <- x[[1]]
	rows <- which(signal != 0)

	direction <- if (agnostic) {
		rep("Neutral", length(rows))
	} else {
		ifelse(signal[rows] > 0, "Bullish", "Bearish")
	}
	above <- direction != "Bullish"

	## TA-Lib marks the bar confirming an earlier
	## pattern (HIKKAKE, HIKKAKEMOD) with 200,
	## which is 2 once normalized
	confirmation <- abs(signal[rows]) %in% c(2, 200)

	## markers of earlier pattern calls on the same bar
	## and side are counted in the chart state so that
	## this call stacks on top of them instead of
	## drawing over them
	state <- .chart_state()
	stack <- state[["pattern_stack"]] %nn% integer()
	stack_keys <- paste(ifelse(above, "above", "below"), x$idx[rows])
	level <- unname(stack[stack_keys])
	level[is.na(level)] <- 0L
	stack[stack_keys] <- level + 1L
	if (!is.null(state)) {
		state[["pattern_stack"]] <- stack
	}

	offset <- 0.15 *
		(high[rows] - low[rows]) +
		level * stats::median(high - low, na.rm = TRUE)

	color <- unname(
		c(
			Bullish = .chart_variables$bullish_body,
			Bearish = .chart_variables$bearish_body,
			Neutral = .chart_variables$foreground_color
		)[direction]
	)

	data.frame(
		idx = x$idx[rows],
		y = ifelse(above, high[rows] + offset, low[rows] - offset),
		above = above,
		direction = direction,
		confirmation = confirmation,
		color = color,
		label = rep(pattern_name, length(rows)),
		## sprintf() keeps zero rows at zero length
		## where paste0() would recycle to one
		hover = sprintf(
			"<b>%s</b><br>%s<br>%s %s",
			pattern_name,
			as.character(x$idx[rows]),
			direction,
			ifelse(confirmation, "confirmation", "pattern")
		),
		## the default flipped in R 4.0; explicit for R >= 3.5
		stringsAsFactors = FALSE
	)
}

## ---- plotly patterns ----

## add pattern markers to a plotly chart: bullish up-triangles,
## bearish down-triangles and neutral diamonds; confirmations
## are drawn as open (outlined) symbols
pattern_ly <- function(
	p,
	x,
	high,
	low,
	pattern_name = "Doji",
	agnostic = FALSE
) {
	markers <- pattern_markers(
		x = x,
		high = high,
		low = low,
		pattern_name = pattern_name,
		agnostic = agnostic
	)

	if (nrow(markers)) {
		symbol <- unname(
			c(
				Bullish = "triangle-up",
				Bearish = "triangle-down",
				Neutral = "diamond"
			)[markers$direction]
		)

		p <- plotly::add_trace(
			p = p,
			x = markers$idx,
			y = markers$y,
			type = "scatter",
			mode = "markers+text",
			marker = list(
				symbol = ifelse(
					markers$confirmation,
					paste0(symbol, "-open"),
					symbol
				),
				color = markers$color,
				size = 10,
				line = list(color = markers$color, width = 1.5)
			),
			text = markers$label,
			textposition = ifelse(markers$above, "top center", "bottom center"),
			textfont = list(color = markers$color, size = 10),
			hovertext = markers$hover,
			hoverinfo = "text",
			name = pattern_name,
			inherit = FALSE,
			showlegend = FALSE
		)
	}

	## realign x-axis to prevent
	## mismatch between main chart and subcharts
	p <- plotly::layout(
		p,
		xaxis = list(
			tickvals = seq_along(x$idx),
			ticktext = x$idx,
			tickmode = "auto"
		)
	)

	return(p)
}

## ---- ggplot2 patterns ----

## add pattern markers to a ggplot2 chart: shapes 24 (up),
## 25 (down) and 23 (diamond), filled for patterns and hollow
## for confirmations. The ggplot2 backend plots integer chart
## positions, so the idx labels are matched against the chart
## and no x-axis realignment is needed
pattern_gg <- function(
	p,
	x,
	high,
	low,
	pattern_name = "Doji",
	agnostic = FALSE
) {
	markers <- pattern_markers(
		x = x,
		high = high,
		low = low,
		pattern_name = pattern_name,
		agnostic = agnostic
	)

	if (!nrow(markers)) {
		return(p)
	}

	markers$.chart_pos <- match(markers$idx, .chart_state()$idx$label)

	## geom_point() takes one constant shape and
	## fill per layer, so each marker style gets
	## its own pair of layers
	Reduce(
		f = function(p, style_markers) {
			direction <- style_markers$direction[1L]
			confirmation <- style_markers$confirmation[1L]
			marker_color <- style_markers$color[1L]

			p +
				ggplot2::geom_point(
					data = style_markers,
					ggplot2::aes(
						x = !!as.name(".chart_pos"),
						y = !!as.name("y")
					),
					shape = unname(c(Bullish = 24, Bearish = 25, Neutral = 23)[
						direction
					]),
					fill = if (confirmation) NA else marker_color,
					color = marker_color,
					stroke = if (confirmation) 1 else 0.5,
					size = 10 * 25.4 / 96
				) +
				ggplot2::geom_text(
					data = style_markers,
					ggplot2::aes(
						x = !!as.name(".chart_pos"),
						y = !!as.name("y"),
						label = !!as.name("label")
					),
					vjust = if (style_markers$above[1L]) -1 else 2,
					color = marker_color,
					size = 10 * 25.4 / 96
				)
		},
		x = split(
			markers,
			list(markers$direction, markers$confirmation),
			drop = TRUE
		),
		init = p
	)
}
