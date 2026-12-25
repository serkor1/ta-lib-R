## script: Trading volume
## objective:
##	Check trading_volume(); it is not a TA-Lib function,
##  so it has no reference values and is checked against
##  the Moving Averages it is built from
##
## author: Serkan Korkmaz

## the Moving Averages of TA_MA() in TA-Lib
##
## NOTE: VWMA is not one of them
moving_averages <- c(
	"SMA",
	"EMA",
	"WMA",
	"DEMA",
	"TEMA",
	"TRIMA",
	"KAMA",
	"MAMA",
	"T3",
	"HMA",
	"ZLEMA",
	"RMA",
	"VIDYA",
	"ALMA",
	"SSF"
)

## check that the volume is returned as it
## is, next to one column for each Moving Average
testthat::test_that(desc = "The volume is returned untouched", code = {
	output <- trading_volume(BTC)

	testthat::expect_identical(
		object = colnames(output),
		expected = c("TradingVolume", "SMA20")
	)

	testthat::expect_identical(
		object = output$TradingVolume,
		expected = BTC$volume
	)
})

for (name in moving_averages) {
	## check that the column is the Moving Average of the
	## volume, and is named after it; a specification with
	## more than a period has to select the right type
	testthat::test_that(
		desc = paste(name, "of the volume equals", name, "on the volume"),
		code = {
			moving_average <- get(name)
			output <- trading_volume(
				BTC,
				maType = list(moving_average(timePeriod = 10))
			)

			## TA_MA() derives the momentum
			## period of VIDYA from the period
			expected <- if (name == "VIDYA") {
				moving_average(
					BTC$volume,
					timePeriod = 10,
					cmoPeriod = 8
				)
			} else if (name == "MAMA") {
				moving_average(BTC$volume)
			} else {
				moving_average(BTC$volume, timePeriod = 10)
			}

			testthat::expect_equal(
				object = output[[2L]],
				expected = as_numbers(expected)[, 1L]
			)

			testthat::skip_if(
				name %in% c("MAMA"),
				message = "Skip column name matching for MAMA"
			)

			testthat::expect_identical(
				object = colnames(output),
				expected = c("TradingVolume", paste0(name, 10))
			)
		}
	)
}

## check that every specification gets a column in the
## order they were passed, and that the lookback is the
## one of the Moving Average that starts last
testthat::test_that(desc = "Several Moving Averages are returned in order", code = {
	output <- trading_volume(
		BTC,
		maType = list(SMA(timePeriod = 5), EMA(timePeriod = 20))
	)

	testthat::expect_identical(
		object = colnames(output),
		expected = c("TradingVolume", "SMA5", "EMA20")
	)

	testthat::expect_identical(
		object = colSums(is.na(output)),
		expected = c(TradingVolume = 0, SMA5 = 4, EMA20 = 19)
	)

	testthat::expect_identical(
		object = attr(output, "lookback"),
		expected = 19L
	)
})

## check that the Moving Averages are optional
testthat::test_that(desc = "No Moving Average returns the volume only", code = {
	testthat::expect_identical(
		object = colnames(trading_volume(BTC, maType = list())),
		expected = "TradingVolume"
	)
})

## check that the output has the class of the input;
## a vector has no class to return and gives a <matrix>
testthat::test_that(desc = "The class of the input is returned", code = {
	testthat::expect_s3_class(trading_volume(BTC), "data.frame")
	testthat::expect_true(is.matrix(trading_volume(SPY)))
	testthat::expect_true(is.matrix(trading_volume(BTC$volume)))

	testthat::skip_if_not_installed("xts")

	testthat::expect_s3_class(trading_volume(GOOGL), "xts")
})

## check that all input classes give the same values
testthat::test_that(desc = "All input classes return the same values", code = {
	reference <- as_numbers(trading_volume(BTC))

	testthat::expect_equal(
		object = as_numbers(trading_volume(as.matrix(BTC))),
		expected = reference
	)

	testthat::expect_equal(
		object = as_numbers(trading_volume(BTC$volume)),
		expected = reference
	)
})

## check that missing rows stay missing and keep
## their place when the missing values are bridged
testthat::test_that(desc = "Missing values are bridged", code = {
	output <- trading_volume(ATOM, na.bridge = TRUE)

	testthat::expect_identical(
		object = rownames(output),
		expected = rownames(ATOM)
	)

	testthat::expect_identical(
		object = is.na(output$TradingVolume),
		expected = is.na(ATOM$volume)
	)

	testthat::expect_true(
		all(is.na(output$SMA20[is.na(ATOM$volume)]))
	)
})

## check that a malformed specification is an error; the
## C code reads the period and the type by position, so
## anything else has to be rejected before it is read
##
## NOTE: SMA(5) is not a specification, as the 5 is
##       taken as the data instead of the period
testthat::test_that(desc = "Malformed specifications are an error", code = {
	testthat::expect_error(
		trading_volume(BTC, maType = list(SMA(5)))
	)

	testthat::expect_error(
		trading_volume(BTC, maType = SMA(timePeriod = 5))
	)

	testthat::expect_error(
		trading_volume(BTC, maType = list(c(10, 99)))
	)
})
