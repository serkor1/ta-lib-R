#' @export
#' @family Pattern Recognition
#'
#' @title Dark Cloud Cover
#' @templateVar .title Dark Cloud Cover
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun dark_cloud_cover
#' @templateVar .family Pattern Recognition
#' @templateVar .formula ~open + high + low + close
#'
#' @description
#' \[DESCRIPTION OF THE INDICATOR\]
#'
#' @section Formula:
#' \[DESCRIPTION OF THE FORMULA\]
#'
#'
#' @template description
#' @template candlestick
dark_cloud_cover <- function(
	x,
	formula,
	penetration = 0.5,
	na.bridge = FALSE,
	...
) {
	UseMethod("dark_cloud_cover")
}

#' @export
#' @usage NULL
#' @rdname dark_cloud_cover
#'
#' @aliases dark_cloud_cover
CDLDARKCLOUDCOVER <- dark_cloud_cover

#' @export
#' @usage NULL
#' @rdname dark_cloud_cover
#'
#' @aliases dark_cloud_cover
darkCloudCover <- dark_cloud_cover

#' @usage NULL
#' @aliases dark_cloud_cover
#'
#' @export
dark_cloud_cover.default <- function(
	x,
	formula,
	penetration = 0.5,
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

	## validate 'formula'-argument
	## if explicitly passed
	if (!missing(formula)) {
		assert_formula(formula)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula.default = ~ open + high + low + close,
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_CDLDARKCLOUDCOVER,
		constructed_series[[1]],
		constructed_series[[2]],
		constructed_series[[3]],
		constructed_series[[4]],
		as.double(penetration),
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge),
		normalize
	)

	## add column name
	names(x) <- "DarkCloudCover"

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases dark_cloud_cover
#'
#' @export
dark_cloud_cover.data.frame <- function(
	x,
	formula,
	penetration = 0.5,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		dark_cloud_cover.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases dark_cloud_cover
#'
#' @export
dark_cloud_cover.matrix <- function(
	x,
	formula,
	penetration = 0.5,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		dark_cloud_cover.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases dark_cloud_cover
#'
#' @export
dark_cloud_cover.xts <- function(
	x,
	formula,
	penetration = 0.5,
	na.bridge = FALSE,
	...
) {
	# nocov start
	if (!requireNamespace("xts", quietly = TRUE)) {
		stop(
			"Package 'xts' is required for <xts> input. ",
			"Install it with install.packages('xts').",
			call. = FALSE
		)
	}
	# nocov end
	as.xts(
		dark_cloud_cover.default(
			x = x,
			formula = formula,
			penetration = penetration,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
CDLDARKCLOUDCOVER_lookback <- darkCloudCover_lookback <- dark_cloud_cover_lookback <- function(
	x,
	formula,
	penetration = 0.5,
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_CDLDARKCLOUDCOVER_lookback,
		as.double(penetration)
	)
}
