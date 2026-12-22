#' @usage NULL
#' @aliases ${FUN}
#'
#' @export
${FUN}.numeric <- function(
	x,
	formula,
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

	## pass the argument directly
	## to 'C'
	x <- as.matrix(
		.Call(
			C_impl_ta_${ALIAS},
			${C_NUMERIC},
			as.integer(get_lead(x)),
			as.logical(na.bridge)
		)
	)

	if (dim(x)[2] == 1L) {
		dim(x) <- NULL
	}
	
	class(x) <- NULL

	x
}
