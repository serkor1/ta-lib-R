#' @export
#' @family Volume Indicators
#'
#' @title Arms Ease of Movement
#' @templateVar .title Arms Ease of Movement
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun arms_ease_of_movement
#' @templateVar .family Volume Indicators
#' @templateVar .formula ~high + low + volume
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
#' @param volumeDivisor ([double]). Volume is divided by this before forming the box ratio. Defaults to `10000`.
#' @template returns
arms_ease_of_movement <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	UseMethod("arms_ease_of_movement")
}

#' @export
#' @usage NULL
#' @rdname arms_ease_of_movement
#'
#' @aliases arms_ease_of_movement
EMV <- arms_ease_of_movement

#' @export
#' @usage NULL
#' @rdname arms_ease_of_movement
#'
#' @aliases arms_ease_of_movement
armsEaseOfMovement <- arms_ease_of_movement

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.default <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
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
		formula.default = ~ high + low + volume,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_EMV,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		as.integer(timePeriod),
		as.double(volumeDivisor),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	set_index(x, x_names)

	## return indicator
	x
}

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.data.frame <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		arms_ease_of_movement.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			volumeDivisor = volumeDivisor,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.matrix <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		arms_ease_of_movement.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			volumeDivisor = volumeDivisor,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.xts <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	assert_xts()

	as.xts(
		arms_ease_of_movement.default(
			x = x,
			cols = cols,
			timePeriod = timePeriod,
			volumeDivisor = volumeDivisor,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
EMV_lookback <- armsEaseOfMovement_lookback <- arms_ease_of_movement_lookback <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_EMV_lookback,
		as.integer(timePeriod),
		as.double(volumeDivisor)
	)
}

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.plotly <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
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
		formula.default = ~ high + low + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- arms_ease_of_movement(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		volumeDivisor = volumeDivisor,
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
	name <- label("EMV", timePeriod, volumeDivisor)

	traces <- list(
		plotly_line(0),
		list(y = ~EMV)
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
				"Arms Ease of Movement"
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
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.ggplot <- function(
	x,
	cols,
	timePeriod = 14,
	volumeDivisor = 10000,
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
		formula.default = ~ high + low + volume,
		...
	)

	## construct indicator
	## from the series
	constructed_indicator <- arms_ease_of_movement(
		x = constructed_series,
		cols = rebuild_formula(
			names(constructed_series)
		),
		timePeriod = timePeriod,
		volumeDivisor = volumeDivisor,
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
		list(y = "EMV")
	)
	name <- label("EMV", timePeriod, volumeDivisor)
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
				"Arms Ease of Movement"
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
