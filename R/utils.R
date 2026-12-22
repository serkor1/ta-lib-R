## script: utility functions
## for the small essential tasks
##
## assert input values
## with and without wrappers
assert <- function(
	x,
	call = sys.call(),
	...
) {
	## exit the function if x is
	## TRUE
	if (x) {
		return(invisible(TRUE))
	}

	system_message <- if (...length()) {
		paste(...)
	} else {
		"Assertion failed"
	}

	stop(
		simpleError(
			message = system_message,
			call = call
		)
	)
}

assert_formula <- function(x) {
	## NOTE: this **could** potentially
	##       be used in
	## assert that it is a formula
	##
	assert(
		x = is.formula(x),
		call = sys.call(sys.parent()),
		"Expected",
		paste0("'", substitute(x), "'"),
		"as <formula>.",
		"Got",
		paste0(
			"<",
			class(x),
			">."
		)
	)
}

assert_numeric <- function(x) {
	## assert that it is <integer>
	## or <double>
	assert(
		x = is.numeric(x),
		call = sys.call(sys.parent()),
		"Expected",
		paste0("'", substitute(x), "'"),
		"as <numeric>.",
		"Got",
		paste0(
			"<",
			class(x)[1L],
			">."
		)
	)
}

assert_column_names <- function(formula, available_variables) {
	## this assert function will give an error
	## if the variables are not found. If it finds
	## similar variables, it will print those.
	##
	## formula is the ultimate truth

	## passed variables
	passed_variables <- all.vars(formula)
	identified_variables <- intersect(
		passed_variables,
		available_variables
	)

	all_identified <- all(passed_variables %in% identified_variables)
	if (!all_identified) {
		## identify similar variables so the user
		## has an idea why it fails
		similar_variables <- grep(
			pattern = paste(passed_variables, collapse = "|"),
			x = available_variables,
			value = TRUE,
			ignore.case = TRUE
		)

		assert(
			x = all_identified,
			call = sys.call(sys.parent(n = 2)),
			paste(
				"Expected to find columns",
				paste0("'", passed_variables, "'", collapse = ", ")
			),
			if (!identical(character(0), similar_variables)) {
				paste0(
					"similar columns found: ",
					paste0("'", similar_variables, "'", collapse = ", ")
				)
			}
		)
	}
}

## class related utility
## functions
is.formula <- function(x) {
	inherits(x, "formula")
}

## candle settings

## general setup
impl_candle_setting <- function(
	setting = 1L,
	range_type = 0L,
	N,
	alpha
) {
	.Call(
		C_set_candle_setting,
		as.integer(setting),
		as.integer(range_type),
		as.integer(N),
		as.double(alpha)
	)
}

candlestick_setting <- function() {
	## 0 RealBody, 1 HighLow, 2 Shadows
	## BodyLong
	impl_candle_setting(
		setting = 0L,
		range_type = 0L,
		N = getOption("talib.BodyLong.N", 10L),
		alpha = getOption("talib.BodyLong.alpha", 1.0)
	)
	## BodyVeryLong
	impl_candle_setting(
		setting = 1L,
		range_type = 0L,
		N = getOption("talib.BodyVeryLong.N", 10L),
		alpha = getOption("talib.BodyVeryLong.alpha", 3.0)
	)
	## BodyShort
	impl_candle_setting(
		setting = 2L,
		range_type = 0L,
		N = getOption("talib.BodyShort.N", 10L),
		alpha = getOption("talib.BodyShort.alpha", 1.0)
	)
	## BodyDoji
	impl_candle_setting(
		setting = 3L,
		range_type = 1L,
		N = getOption("talib.BodyDoji.N", 10L),
		alpha = getOption("talib.BodyDoji.alpha", 0.1)
	)
	## ShadowLong
	impl_candle_setting(
		setting = 4L,
		range_type = 0L,
		N = getOption("talib.ShadowLong.N", 0L),
		alpha = getOption("talib.ShadowLong.alpha", 1.0)
	)
	## ShadowVeryLong
	impl_candle_setting(
		setting = 5L,
		range_type = 0L,
		N = getOption("talib.ShadowVeryLong.N", 0L),
		alpha = getOption("talib.ShadowVeryLong.alpha", 2.0)
	)
	## ShadowShort
	impl_candle_setting(
		setting = 6L,
		range_type = 2L,
		N = getOption("talib.ShadowShort.N", 10L),
		alpha = getOption("talib.ShadowShort.alpha", 1.0)
	)
	## ShadowVeryShort
	impl_candle_setting(
		setting = 7L,
		range_type = 1L,
		N = getOption("talib.ShadowVeryShort.N", 10L),
		alpha = getOption("talib.ShadowVeryShort.alpha", 0.1)
	)
	## Near
	impl_candle_setting(
		setting = 8L,
		range_type = 1L,
		N = getOption("talib.Near.N", 5L),
		alpha = getOption("talib.Near.alpha", 0.2)
	)
	## Far
	impl_candle_setting(
		setting = 9L,
		range_type = 1L,
		N = getOption("talib.Far.N", 5L),
		alpha = getOption("talib.Far.alpha", 0.6)
	)
	## Equal
	impl_candle_setting(
		setting = 10L,
		range_type = 1L,
		N = getOption("talib.Equal.N", 5L),
		alpha = getOption("talib.Equal.alpha", 0.05)
	)

	invisible(NULL)
}

index <- function(x) {
	UseMethod("index")
}

#' @export
index.default <- function(x) {
	rownames(x)
}

#' @export
index.xts <- function(x) {
	attr(
		x = x,
		which = "index"
	)
}

## Index
set_index <- function(x, value) {
	UseMethod("set_index", object = value)
}

#' @export
set_index.default <- function(x, value) {
	stop(
		"Cannot set the index from <",
		class(value)[1L],
		">. Expected <character> rownames or a <numeric> <xts>-index.",
		call. = FALSE
	)
}

#' @export
set_index.character <- function(x, value) {
	if (is.matrix(x)) {
		.Call(
			C_index_matrix,
			x,
			value,
			colnames(x)
		)
	} else {
		## set the rownames
		.Call(
			C_index_data_frame,
			x,
			value
		)
	}

	return(invisible(NULL))
}

#' @export
set_index.numeric <- function(x, value) {
	.Call(
		C_index_xts,
		x,
		value
	)

	return(invisible(NULL))
}

## rownaming
set_rownames <- function(x, x_names) {
	UseMethod("set_rownames")
}

#' @export
set_rownames.data.frame <- function(x, x_names) {
	## set the rownames
	.Call(
		C_index_data_frame,
		x,
		x_names
	)

	return(invisible(NULL))
}

#' @export
set_rownames.matrix <- function(x, x_names) {
	## set the rownames
	.Call(
		C_index_matrix,
		x,
		x_names,
		colnames(x)
	)

	return(invisible(NULL))
}

#' @export
as.data.frame.TA_object <- function(
	x,
	row.names,
	optional,
	...
) {
	## extract 'lookback' attribute
	lookback_attribute <- attr(
		x,
		"lookback",
		TRUE
	)

	## the indicator is a <list> of columns
	## with the index of the input as its last
	## element
	if (!is.matrix(x) && is.list(x)) {
		index <- x$index

		x <- as.data.frame(
			x = x[-length(x)],
			row.names = index
		)
	}

	if (is.matrix(x)) {
		if (is.double(x)) {
			x <- .Call(
				C_map_dfr_double,
				x
			)
		}
		if (is.integer(x)) {
			x <- .Call(
				C_map_dfr_integer,
				x
			)
		}
	}

	attr(x, "lookback") <- lookback_attribute

	return(x)
}

#' @export
as.matrix.TA_object <- function(x, ...) {
	## extract 'lookback' attribute
	lookback_attribute <- attr(x, "lookback", TRUE)

	## the index is the last element, but
	## vectors have no index
	index <- x$index
	columns <- if (is.null(index)) unclass(x) else x[-length(x)]

	xx <- do.call(
		what = cbind,
		args = columns
	)

	if (!is.null(index)) {
		set_rownames(
			x = xx,
			x_names = index
		)
	}

	class(xx) <- c("matrix", "array")

	attr(xx, "lookback") <- lookback_attribute

	return(xx)
}


## map <matrix> to <data.frames>
map_dfr <- function(x) {
	UseMethod("map_dfr")
}

#' @export
map_dfr.TA_object <- function(x) {
	as.data.frame(x)
}

#' @export
map_dfr.double <- function(x) {
	if (!is.matrix(x)) {
		stop("'x' has to be a <matrix>")
	}

	lookback_attribute <- attr(x, "lookback", TRUE)

	x <- .Call(C_map_dfr_double, x)

	attr(x, "lookback") <- lookback_attribute

	x
}

#' @export
map_dfr.integer <- function(x) {
	if (!is.matrix(x)) {
		stop("'x' has to be a <matrix>")
	}

	lookback_attribute <- attr(x, "lookback", TRUE)

	x <- .Call(C_map_dfr_integer, x)
	attr(x, "lookback") <- lookback_attribute

	x
}

mapMaType <- function(x) {
	## see R/MAType.R for the
	## available codes
	name <- names(maType)[match(as.maType(x), maType)]

	if (is.na(name)) "Unknown" else name
}

## maType
##
## Description:
## 	A small S3 that helps mapping
##  maTypes to <integers> and <characters>
##
as.maType <- function(x, ...) {
	UseMethod("as.maType")
}

#' @export
as.maType.maType <- function(x, ...) {
	as.integer(x$maType)
}

## maSpec
##
## Description:
##  The period and the code of a Moving Average
##  specification, in the order trading_volume()
##  reads them in C
##
as.maSpec <- function(x, ...) {
	UseMethod("as.maSpec")
}

#' @export
as.maSpec.maType <- function(x, ...) {
	## NOTE: MAMA has no period; TA_MA() ignores it
	##       for MAMA but still validates it, so a
	##       mock period (its default) is passed
	as.integer(c(x$timePeriod %nn% 30L, x$maType))
}

#' @export
as.maSpec.default <- function(x, ...) {
	assert(
		inherits(x, "maType"),
		call = sys.call(),
		paste0(
			"Expected class <maType> got <",
			class(x),
			"> instead."
		)
	)
}

#' @export
as.maType.double <- function(x, ...) {
	as.integer(x)
}

#' @export
as.maType.integer <- as.maType.double

as.xts <- function(
	x,
	attributes = NULL
) {
	UseMethod("as.xts")
}

#' @export
as.xts.TA_object <- function(
	x,
	attributes = NULL
) {
	## the indicator is a <list> of columns
	## with the index of the input as its last
	## element: extract the index and 'lookback'
	## before the <list> is collapsed
	index <- x$index
	lookback <- attr(
		x,
		"lookback",
		TRUE
	)

	x <- do.call(
		what = cbind,
		args = x[-length(x)]
	)

	attr(x, "index") <- index
	attr(x, "lookback") <- lookback
	class(x) <- c("xts", "zoo")

	## carry the user attributes of the input
	attributes <- attributes[
		setdiff(names(attributes), "lookback")
	]

	## append the attributes conditionally
	## to avoid shenanigans
	if (length(attributes) > 0L) {
		xts::xtsAttributes(x) <- attributes
	}

	x
}
