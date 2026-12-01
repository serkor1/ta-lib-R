if (requireNamespace("xts", quietly = TRUE)) {
	library(xts)
}

## every indicator is exported under
## its upper-case TA-Lib name
indicators <- sort(
	grep(
		"^[A-Z][A-Z0-9_]*$",
		getNamespaceExports("talib"),
		value = TRUE
	)
)

## call an indicator by name on OHLCV data
## while accounting for the few that need
## something other than the data itself
call_indicator <- function(name, x, ...) {
	indicator <- get(name)

	## two input series
	if (name %in% c("BETA", "CORREL")) {
		return(indicator(x[, "high"], x[, "low"], ...))
	}

	## rolling functions take a vector instead of 'cols'
	if (!"cols" %in% names(formals(indicator))) {
		return(indicator(x[, "close"], ...))
	}

	## requires a period for each row
	if (name == "MAVP") {
		return(indicator(x, periods = rep(5, nrow(x)), ...))
	}

	indicator(x, ...)
}

## strip names and types so
## only the numbers are compared
as_numbers <- function(x) {
	x <- unname(
		as.matrix(
			as.data.frame(x)
		)
	)

	storage.mode(x) <- "double"

	x
}

## number of leading rows without
## a value in any column
leading_missing <- function(x) {
	has_value <- rowSums(!is.na(as_numbers(x))) > 0

	if (any(has_value)) which(has_value)[1L] - 1L else length(has_value)
}
