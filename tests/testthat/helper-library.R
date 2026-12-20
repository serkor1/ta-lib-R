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

	## rolling functions take a vector instead of 'formula'
	if (!"formula" %in% names(formals(indicator))) {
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

## set options for the duration of the calling
## test, and restore the previous values when it ends
##
## NOTE: on.exit() is registered in the frame of the
##       caller, so the cleanup belongs to the test
##       and not to this function
local_options <- function(..., frame = parent.frame()) {
	old <- options(...)

	do.call(
		on.exit,
		list(bquote(options(.(old))), add = TRUE),
		envir = frame
	)

	invisible(old)
}

## exported generics with a method for a class,
## as registered in the NAMESPACE
methods_of <- function(class) {
	pattern <- paste0("^S3method\\((.*),", class, "\\)$")
	lines <- readLines(system.file("NAMESPACE", package = "talib"))

	sort(
		intersect(
			sub(pattern, "\\1", grep(pattern, lines, value = TRUE)),
			getNamespaceExports("talib")
		)
	)
}

## values to try instead of the default of an argument;
## whole numbers are periods and types, the rest are
## factors with a limited range, so some of the values
## can be rejected
alternatives <- function(default) {
	if (default %% 1 == 0) {
		default + c(1, 2)
	} else {
		default * c(0.5, 0.1, 1.5)
	}
}
