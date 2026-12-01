#' @export
#' @family Pattern Recognition
#'
#' @title Long Legged Doji
#' @templateVar .title Long Legged Doji
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun long_legged_doji
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @returns
#' An object of same [class] and [length] of `x`:
#'
#' \describe{
#'  \item{CDLLONGLEGGEDDOJI}{[integer]}
#' }
#'
#' Pattern codes depend on `options(talib.normalize)`:
#'
#' * If `TRUE`: `1` = identified pattern; `-1` = identified bearish pattern.
#' * If `FALSE`: `100` = identified pattern; `-100` = identified bearish pattern.
#' * `0` = no pattern.
#'
#' @template description
#' @template candlestick
long_legged_doji <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("long_legged_doji")
}

#' @export
#' @usage NULL
#' @rdname long_legged_doji
#'
#' @aliases long_legged_doji
CDLLONGLEGGEDDOJI <- long_legged_doji

#' @export
#' @usage NULL
#' @rdname long_legged_doji
#'
#' @aliases long_legged_doji
longLeggedDoji <- long_legged_doji

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.default <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	## get candlestick pattern
	## options
	##
	## NOTE: this adds an overhead
	##       of ~60% (from 50 microseconds to 80 microseconds) it needs to be set outside of the function without bloating the number of functions
	candlestick_setting()

	## get normalization option
	normalize <- as.logical(
		getOption("talib.normalize", TRUE)
	)

	## validate 'cols'-argument
	## if explicitly passed
	if (!missing(cols)) {
		assert_formula(cols)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~ open + high + low + close,
		formula = cols,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CDLLONGLEGGEDDOJI,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "CDLLONGLEGGEDDOJI"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		long_legged_doji.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		long_legged_doji.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		long_legged_doji.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
CDLLONGLEGGEDDOJI_lookback <- longLeggedDoji_lookback <- long_legged_doji_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLLONGLEGGEDDOJI_lookback
	)
}

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.plotly <- function(
	x,
	cols,
	na.bridge = FALSE,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- long_legged_doji(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		na.bridge = na.bridge
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {plotly}-object
	state <- .chart_state()
	plotly_object <- pattern_ly(
		p = state[["main"]],
		x = constructed_indicator,
		high = constructed_series[[2]],
		low = constructed_series[[3]],
		pattern_name = label("CDLLONGLEGGEDDOJI"),
		agnostic = TRUE
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases long_legged_doji
#'
#' @export
long_legged_doji.ggplot <- function(
	x,
	cols,
	na.bridge = FALSE,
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
		formula.default = ~ open + high + low + close,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- long_legged_doji(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		na.bridge = na.bridge
	)

	## add conditional idx
	constructed_indicator[["idx"]] <- add_idx(
		constructed_series
	)

	## construct {ggplot2}-object
	state <- .chart_state()
	ggplot_object <- pattern_gg(
		p = state[["main"]],
		x = constructed_indicator,
		high = constructed_series[[2]],
		low = constructed_series[[3]],
		pattern_name = label("CDLLONGLEGGEDDOJI"),
		agnostic = TRUE
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
