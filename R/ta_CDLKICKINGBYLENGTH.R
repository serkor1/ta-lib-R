#' @export
#' @family Pattern Recognition
#'
#' @title Kicking - bull/bear determined by the longer marubozu
#' @templateVar .title Kicking - bull/bear determined by the longer marubozu
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun kicking_by_length
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @returns
#' An object of same [class] and [length] of `x`:
#'
#' \describe{
#'  \item{CDLKICKINGBYLENGTH}{[integer]}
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
kicking_by_length <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	UseMethod("kicking_by_length")
}

#' @export
#' @usage NULL
#' @rdname kicking_by_length
#'
#' @aliases kicking_by_length
CDLKICKINGBYLENGTH <- kicking_by_length

#' @export
#' @usage NULL
#' @rdname kicking_by_length
#'
#' @aliases kicking_by_length
kickingByLength <- kicking_by_length

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.default <- function(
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
		C_impl_ta_CDLKICKINGBYLENGTH,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	colnames(x) <- "CDLKICKINGBYLENGTH"

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.data.frame <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		kicking_by_length.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.matrix <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		kicking_by_length.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.xts <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		kicking_by_length.default(
			x = x,
			cols = cols,
			na.bridge = na.bridge,
			...
		)
	)
}


#' @usage NULL
CDLKICKINGBYLENGTH_lookback <- kickingByLength_lookback <- kicking_by_length_lookback <- function(
	x,
	cols,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLKICKINGBYLENGTH_lookback
	)
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.plotly <- function(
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
	constructed_indicator <- kicking_by_length(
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
		pattern_name = label(
			"Kicking - bull/bear determined by the longer marubozu"
		),
		agnostic = FALSE
	)
	state[["main"]] <- plotly_object

	plotly_object
}

#' @usage NULL
#' @aliases kicking_by_length
#'
#' @export
kicking_by_length.ggplot <- function(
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
	constructed_indicator <- kicking_by_length(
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
		pattern_name = label(
			"Kicking - bull/bear determined by the longer marubozu"
		),
		agnostic = FALSE
	)
	state[["main"]] <- ggplot_object

	ggplot_object
}
