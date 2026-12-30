## script: Rolling statistics
## objective:
##	Check the interface of the rolling statistics; they
##  take a vector instead of a <data.frame> with 'formula',
##  so they do not share the checks of the other indicators
rolling_statistics <- grep(
	"^rolling_",
	getNamespaceExports("talib"),
	value = TRUE
)

## skip rolling_maximum_drawdown
## 	Its not a rolling statistic as per upstream defintion
##  - Perhaps ask whether that is a bug
rolling_statistics <- rolling_statistics[
	!grepl(
		pattern = "drawdown",
		x = rolling_statistics
	)
]

for (name in sort(rolling_statistics)) {
	statistic <- get(name)

	## two of the statistics compare two series
	bivariate <- "y" %in% names(formals(statistic))
	call_statistic <- function(x, y, ...) {
		if (bivariate) statistic(x, y, ...) else statistic(x, ...)
	}

	## check that a vector returns a vector of the same
	## length, so the result lines up with the input
	testthat::test_that(
		desc = paste(name, "returns a vector for <numeric> input"),
		code = {
			output <- call_statistic(BTC$close, BTC$open)

			testthat::expect_true(is.numeric(output))
			testthat::expect_null(dim(output))
			testthat::expect_equal(
				object = length(output),
				expected = nrow(BTC)
			)
		}
	)

	## check that input with several columns is an error;
	## flattening it would calculate across the columns
	testthat::test_that(
		desc = paste(name, "rejects input with several columns"),
		code = {
			testthat::expect_error(
				call_statistic(BTC, BTC$open),
				"univariate"
			)
			testthat::expect_error(
				call_statistic(as.matrix(BTC), BTC$open),
				"univariate"
			)
		}
	)

	## check that <xts> input returns <xts> with the index
	## and the values of the vector path
	testthat::test_that(
		desc = paste(name, "returns <xts> for <xts> input"),
		code = {
			testthat::skip_if_not_installed("xts")

			series <- xts::xts(
				as.matrix(BTC),
				order.by = as.POSIXct(rownames(BTC))
			)
			output <- call_statistic(series[, "close"], series[, "open"])

			testthat::expect_true(inherits(output, "xts"))
			testthat::expect_equal(
				object = zoo::index(output),
				expected = zoo::index(series)
			)
			testthat::expect_equal(
				object = as_numbers(output),
				expected = as_numbers(call_statistic(BTC$close, BTC$open))
			)
		}
	)

	## check that missing values are bridged; the length
	## is kept and the missing position stays missing
	testthat::test_that(
		desc = paste(name, "bridges missing values"),
		code = {
			x <- BTC$close
			x[100] <- NA

			output <- call_statistic(x, BTC$open, na.bridge = TRUE)

			testthat::expect_equal(
				object = length(output),
				expected = length(x)
			)
			testthat::expect_true(is.na(output[100]))
			testthat::expect_true(all(is.finite(utils::tail(output, 100))))
		}
	)
}
