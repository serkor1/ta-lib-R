## script: Parity agains TA-Lib (Python)
## objective:
##	Compare output in {talib} against TA-Lib (Python)
##  assuming that TA-Lib (Core) calculates everything
##  correctly.
##
## author: Serkan Korkmaz
as_numbers <- function(x) {
	## strip names and types so
	## only the numbers are compared
	x <- unname(
		as.matrix(
			as.data.frame(x)
		)
	)

	## enforce double mode
	storage.mode(x) <- "double"

	x
}

## call the wrapper with default values
## while accounting for varying input where
## necessary; for example TA_CORREL which calculates
## the correlation between two series.
call_default <- function(name, indicator) {
	if (name %in% c("BETA", "CORREL")) {
		return(indicator(BTC$high, BTC$low))
	}

	## rolling functions take a vector instead of 'cols'
	if (!"cols" %in% names(formals(indicator))) {
		return(indicator(BTC$close))
	}

	indicator(BTC)
}

files <- list.files(
	path = testthat::test_path("..", "parity"),
	pattern = "\\.rda$",
	full.names = TRUE
)

for (file in files) {
	name <- sub("\\.rda$", "", basename(file))
	indicator <- get0(
		name,
		envir = asNamespace("talib"),
		mode = "function",
		inherits = FALSE
	)

	## upstream functions without a wrapper
	if (is.null(indicator)) {
		next
	}

	testthat::test_that(
		desc = paste(name, "matches upstream TA-Lib"),
		code = {
			## upstream reports candlestick patterns as +/-100
			withr::local_options(talib.normalize = FALSE)

			testthat::expect_equal(
				object = as_numbers(call_default(name, indicator = indicator)),
				expected = as_numbers(readRDS(file))
			)
		}
	)
}
