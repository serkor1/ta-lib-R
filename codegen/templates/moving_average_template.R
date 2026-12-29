#' @export
#' @family ${FAMILY}
#'
#' @title ${TITLE}
#' @templateVar .title ${TITLE}
#' @templateVar .author Serkan Korkmaz
#' @templateVar .fun ${FUN}
#' @templateVar .family ${FAMILY}
#' @templateVar .formula ${FORMULA}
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
#spec##' @details
#spec##' When passed without 'x', [${FUN}] functions as an 'Moving Average'-specification which is used in, for example, [stochastic] when constructing the smoothing lines.
#spec##'
#spec##' When called without 'x' it will return a named list which is used for the
#spec##' indicators that supports various Moving Average specifications.
#spec##'
#' @template description
${PARAM_DOCS}
#' @template returns
${FUN} <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
	na.bridge = FALSE,
	...
) {

#spec#	## if 'x' is missing ${FUN} functions
#spec#	## as a Moving Average Specification
#spec#	if (missing(x)) {
#spec#		## construct Moving Average specification
#spec#		## from call
#spec#		x <- structure(
#spec#			list(
#spec#				${SPEC_FIELDS},
#spec#				maType = ${MA_TYPE}
#spec#			),
#spec#			class = "maType"
#spec#		)
#spec#
#spec#		return(x)
#spec#	}
#spec#
	UseMethod("${FUN}")
}

#' @export
#' @usage NULL
#' @rdname ${FUN}
#'
#' @aliases ${FUN}
${ALIAS} <- ${FUN}
#camel#
#camel##' @export
#camel##' @usage NULL
#camel##' @rdname ${FUN}
#camel##'
#camel##' @aliases ${FUN}
#camel#${CAMEL} <- ${FUN}

#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.default <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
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
		formula.default = ${MA_FORMULA},
		formula = formula,
		...
	)

	## extract rownames
	## for later attachment
	x_names <- index(constructed_series)

	${MA_FALLBACK}

	## calculate indicator and
	## return as data.frame
	x <- .Call(
		C_impl_ta_${ALIAS},
		${MA_C_SERIES},
		as.integer(get_lead(constructed_series)),
		as.logical(na.bridge)
	)

	## readd rownames
	attr(x, "index") <- x_names

	## return indicator
	x
}

#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.data.frame <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
	na.bridge = FALSE,
	...
) {
	as.data.frame(
		${FUN}.default(
			x = x,
			${MA_PSERIES}
			${PARGS}
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.matrix <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
	na.bridge = FALSE,
	...
) {
	as.matrix(
		${FUN}.default(
			x = x,
			${MA_PSERIES}
			${PARGS}
			formula = formula,
			na.bridge = na.bridge,
			...
		)
	)
}

#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.xts <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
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
		${FUN}.default(
			x = x,
			${MA_PSERIES}
			${PARGS}
			formula = formula,
			na.bridge = na.bridge,
			...
		),
		attributes = xts::xtsAttributes(x)
	)

}

#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.numeric <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
	na.bridge = FALSE,
	...
) {

	## warn if 'formula' have been
	## passed just to make sure
	## the user knows its not possible
	## or relevant
	if (!missing(formula)) {
		warning("'formula' is passed but is unused for vectors.")
	}

	if (...length()) {
		warning("'...' is passed but is unused for vectors.")
	}

	## calculate the indicator
	## with bare call to avoid
	## additional copies on univariate
	## output (was as.matrix before)
	x <- .Call(
		C_impl_ta_${ALIAS},
		${C_NUMERIC},
		as.integer(get_lead(x)),
		as.logical(na.bridge)
	)

	if (length(x) == 1L) {
		lookback <- attr(x, "lookback")
		x <- x[[1L]]
		attr(x, "lookback") <- lookback
		return(x)
	}

	x
}

#' @usage NULL
${ALIAS}_lookback <- ${CAMEL_LOOKBACK}${FUN}_lookback <- function(
	x,
	formula,
	${MA_SERIES}
	${ARGS}
	na.bridge = FALSE,
	...
) {
	.Call(
		C_impl_ta_${ALIAS}_lookback${C_SIGNATURE_LOOKBACK}
	)
}
