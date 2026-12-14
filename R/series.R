## script: series
## Internal column-resolution layer used by every ta_* indicator.
## Centralises formula handling, default-formula fallback, and the
## matrix -> data.frame coercion so wrappers stay thin.

#' Resolve indicator inputs (internal generic)
#'
#' All `ta_*` wrappers route through `series()` to produce the data
#' frame that the C layer consumes.
#'
#' Not part of the public API - call the indicator functions instead.
#' Effectively a thin wrapper around [stats::model.frame()].
#'
#' @param x Dispatch target: a `formula`.
#'   May be omitted by the caller, in which case `formula.default` is
#'   substituted in so dispatch always has a real target.
#' @param formula.default The indicator's default formula
#'   (e.g. `~close`, `~high + low + close`). Used as the fallback for
#'   `x` and as the minimum-length check in .
#' @param ... Forwarded to the dispatched method - typically `data`
#'   plus optional `subset` for [stats::model.frame()].
#'
#' @return A data frame holding the columns required by the indicator,
#'   optionally subset per the formula.
#' @noRd
series <- function(
	x,
	formula, ## passed formula
	formula.default, ## default formula
	...
) {
	UseMethod("series", x)
}

#' @export
series.default <- function(
	x,
	formula,
	formula.default,
	...
) {
	## classed inputs (zoo, tibble-likes, ...) defer to
	## as.data.frame() for proper method dispatch
	series(
		x = as.data.frame(x),
		formula = formula,
		formula.default = formula.default,
		...
	)
}

#' Formula method - the main column-resolution path.
#'
#' Validates that an explicit `x` covers at least the variables
#' expected by `formula.default`, fast-coerces plain numeric matrices
#' via the C helper in `src/dataframe.c`, defers classed inputs (xts,
#' zoo, tibble, ...) to [as.data.frame()] for proper method dispatch,
#' then builds the model frame. Skips [stats::model.frame()] entirely
#' when `...` is empty - a small allocation win on the common
#' bare-data path.
#'
#' @param x A `formula` selecting OHLCV columns (e.g. `~close`,
#'   `~high + low + close`). Falls back to `formula.default` when
#'   missing - the generic populates `x`, but `UseMethod()` re-invokes
#'   with the original args, so the missing check has to repeat here.
#' @param formula.default The indicator's default formula. Sets the
#'   minimum acceptable length for an explicit `x`.
#' @param data A data frame, plain numeric matrix, or any object with
#'   an [as.data.frame()] method.
#' @param ... Forwarded to [stats::model.frame()] - typically `subset`.
#' @noRd
#' @export
series.data.frame <- function(
	x,
	formula,
	formula.default,
	...
) {
	# ## UseMethod re-invokes the method with the *original* arguments,
	# ## so a missing `x` in the generic stays missing here even though
	# ## the generic assigned it. Re-resolve before touching `x`.
	if (missing(formula)) {
		formula <- formula.default
	}

	## An explicit formula must cover at least the variables expected by
	## the indicator's default. A longer formula is allowed - downstream
	## code only consumes what it needs.
	formula_length <- length(all.vars(formula))
	default_length <- length(all.vars(formula.default))

	assert(
		x = formula_length >= default_length,
		call = sys.call(sys.parent()),
		paste0("Expected 'cols' length to be ", default_length, "."),
		paste0("Got length ", formula_length, "."),
		paste0(
			"Uses ",
			paste0("'", all.vars(formula.default), "'", collapse = ", "),
			" by default."
		)
	)

	assert_column_names(
		formula = formula,
		available_variables = colnames(x)
	)

	dots_quoted <- as.list(substitute(list(...)))[-1L]

	## column subsetting drops custom attributes;
	## carry 'lookback' so get_lead() can read it
	lookback_attribute <- attr(x, "lookback", TRUE)

	if (length(dots_quoted) == 0L) {
		output <- x[, all.vars(formula), drop = FALSE]
	} else {
		output <- do.call(
			stats::model.frame,
			c(list(formula = formula, data = x), dots_quoted),
			quote = FALSE
		)
	}

	attr(output, "lookback") <- lookback_attribute

	output
}

#' @export
series.matrix <- function(
	x,
	formula,
	formula.default,
	...
) {
	## convert to <data.frame>
	## and pass into series
	x <- map_dfr(x)

	series(
		x = x,
		formula = formula,
		formula.default = formula.default
	)
}

#' @export
series.xts <- function(
	x,
	formula,
	formula.default,
	...
) {
	## reclass 'x' so downstream can
	## can handle the output
	class(x) <- c(
		class(x),
		"ta_series"
	)

	## fast-track univariate input: a single-column <xts>
	## is consumed as-is when the indicator expects a single
	## series, regardless of its column name
	if (missing(formula)) {
		if (NCOL(x) == 1L && length(all.vars(formula.default)) == 1L) {
			return(x)
		}

		## if the formula is not passed
		## it should be replaced by the default
		formula <- formula.default
	}

	if (...length()) {
		warning(
			"'...' is passed but is unused for <xts>.",
			call. = FALSE
		)
	}

	## an explicit formula must cover at least the variables
	## expected by the indicator's default. A longer formula is
	## allowed - downstream code only consumes what it needs.
	formula_length <- length(all.vars(formula))
	default_length <- length(all.vars(formula.default))

	assert(
		x = formula_length >= default_length,
		call = sys.call(sys.parent()),
		paste0("Expected 'cols' length to be ", default_length, "."),
		paste0("Got length ", formula_length, "."),
		paste0(
			"Uses ",
			paste0("'", all.vars(formula.default), "'", collapse = ", "),
			" by default."
		)
	)

	passed_variables <- all.vars(formula)
	available_variables <- colnames(x)

	lowered_passed <- tolower(passed_variables)
	lowered_available <- tolower(available_variables)

	## match matrix: one row per formula variable, one column
	## per <xts> column. Exact name matches win over
	## quantmod-style suffix matches (close -> TICKER.Close) so
	## a plain 'Close' column is preferred over 'Adj.Close';
	## columns are resolved in formula order because the C layer
	## consumes them positionally
	exact_hits <- outer(
		lowered_passed,
		lowered_available,
		`==`
	)

	suffix_hits <- outer(
		paste0(".", lowered_passed),
		lowered_available,
		function(suffix, name) endsWith(name, suffix)
	)

	suffix_hits[rowSums(exact_hits) > 0L, ] <- FALSE

	hits <- exact_hits | suffix_hits
	matches <- rowSums(hits)

	assert(
		x = all(matches > 0L),
		call = sys.call(sys.parent()),
		paste(
			"Expected to find columns",
			paste0("'", passed_variables, "'", collapse = ", ")
		),
		paste0(
			"available columns: ",
			paste0("'", available_variables, "'", collapse = ", ")
		)
	)

	assert(
		x = all(matches == 1L),
		call = sys.call(sys.parent()),
		paste(
			"Ambiguous columns",
			paste0("'", passed_variables[matches > 1L], "'", collapse = ", "),
			"."
		),
		paste0(
			"Matches: ",
			paste0(
				"'",
				available_variables[
					colSums(hits[matches > 1L, , drop = FALSE]) > 0L
				],
				"'",
				collapse = ", "
			),
			"."
		)
	)

	## the single TRUE per row is the resolved column
	identified_columns <- max.col(hits, ties.method = "first")

	x[, identified_columns, drop = FALSE]
}
