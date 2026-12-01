#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.${METHOD} <- function(
	x,
	${MA_SERIES}
	${ARGS}
	cols,
	na.bridge = FALSE,
	...) {

#plotly#	## check that input value
#plotly#	## 'x' is <plotly>-object
#plotly#	assert_plotly_object(x)
#ggplot#	## check ggplot2 availability
#ggplot#	assert_ggplot2()

	## check that input value
	## 'cols' is a <formula>-objet
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series from
	## {${METHOD}}-object
	constructed_series <- series(
		x = x,
		formula = cols,
		formula.default = ${MA_FORMULA},
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- ${FUN}(
		x = constructed_series,
		${MA_PSERIES}
		cols = rebuild_formula(
			names(constructed_series)
		),
		${PARGS}
		na.bridge = TRUE
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {${PKG}}-object
	state <- .chart_state()
	${METHOD}_object <- build_${METHOD}(
		init = state[["main"]],
#plotly#		traces = c(
#plotly#			list(
#plotly#				list(
#plotly#					y = ~${ALIAS},
#plotly#					legendgroup = "MovingAverage",
#plotly#					legendgrouptitle = list(
#plotly#						text = "Moving Averages"
#plotly#					)
#plotly#				)
#plotly#			),
#plotly#			## outputs besides the moving
#plotly#			## average itself, eg FAMA,
#plotly#			## are drawn dashed
#plotly#			lapply(
#plotly#				setdiff(
#plotly#					names(constructed_indicator),
#plotly#					c("${ALIAS}", "idx")
#plotly#				),
#plotly#				function(column) {
#plotly#					list(
#plotly#						y = stats::as.formula(paste0("~", column)),
#plotly#						name = label(column${CARGS}),
#plotly#						line = list(dash = "dash"),
#plotly#						legendgroup = "MovingAverage",
#plotly#						legendgrouptitle = list(
#plotly#							text = "Moving Averages"
#plotly#						)
#plotly#					)
#plotly#				}
#plotly#			)
#plotly#		),
#ggplot#		layers = c(
#ggplot#			list(
#ggplot#				list(
#ggplot#					y = "${ALIAS}"
#ggplot#				)
#ggplot#			),
#ggplot#			## outputs besides the moving
#ggplot#			## average itself, eg FAMA,
#ggplot#			## are drawn dashed
#ggplot#			lapply(
#ggplot#				setdiff(
#ggplot#					names(constructed_indicator),
#ggplot#					c("${ALIAS}", "idx")
#ggplot#				),
#ggplot#				function(column) {
#ggplot#					list(
#ggplot#						y = column,
#ggplot#						name = label(column${CARGS}),
#ggplot#						dash = TRUE
#ggplot#					)
#ggplot#				}
#ggplot#			)
#ggplot#		),
		name = label("${ALIAS}"${CARGS}),
		decorators = list(),
		data = constructed_indicator
	)
	state[["main"]] <- ${METHOD}_object

	${METHOD}_object
}
