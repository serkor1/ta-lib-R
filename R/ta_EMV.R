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
	formula,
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
	formula,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	## validate 'formula'-argument
	## if explicitly passed
	if (!missing(formula)) {
		assert_formula(formula)
	}

	## construct series
	## from input
	constructed_series <- series(
		x = x,
		formula = formula,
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
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases arms_ease_of_movement
#'
#' @export
arms_ease_of_movement.data.frame <- function(
	x,
	formula,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		arms_ease_of_movement.default(
			x = x,
			formula = formula,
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
	formula,
	timePeriod = 14,
	volumeDivisor = 10000,
	na.bridge = FALSE,
	...
) {
	as.matrix(
		arms_ease_of_movement.default(
			x = x,
			formula = formula,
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
	formula,
	timePeriod = 14,
	volumeDivisor = 10000,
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
		arms_ease_of_movement.default(
			x = x,
			formula = formula,
			timePeriod = timePeriod,
			volumeDivisor = volumeDivisor,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)
}

#' @usage NULL
EMV_lookback <- armsEaseOfMovement_lookback <- arms_ease_of_movement_lookback <- function(
	x,
	formula,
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
