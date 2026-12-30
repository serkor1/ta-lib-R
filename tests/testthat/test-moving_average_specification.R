## script: Moving Average specifications
## objective:
##	Check that a Moving Average called without data
##  returns a specification, and that the specification
##  selects that Moving Average when it is passed to
##  another indicator
##
## author: Serkan Korkmaz

## the Moving Averages are the indicators
## that return a specification without data
moving_averages <- Filter(
	function(name) {
		inherits(
			tryCatch(get(name)(), error = function(error) NULL),
			"maType"
		)
	},
	indicators
)

## the normalized codes of the Moving Averages; they
## run from 0 to the number of Moving Averages minus 1
##
## NOTE: these are not the codes of TA_MAType in TA-Lib,
##       which skips 10 and 11 ('disabled' and 'default')
codes <- c(
	SMA = 0L,
	EMA = 1L,
	WMA = 2L,
	DEMA = 3L,
	TEMA = 4L,
	TRIMA = 5L,
	KAMA = 6L,
	MAMA = 7L,
	T3 = 8L,
	HMA = 9L,
	ZLEMA = 10L,
	RMA = 11L,
	VIDYA = 12L,
	ALMA = 13L,
	SSF = 14L,
	USF = 15L
)

## check that the exported codes are the
## normalized codes, without gaps
testthat::test_that(desc = "maType holds the normalized codes", code = {
	testthat::expect_identical(
		object = maType,
		expected = codes
	)

	testthat::expect_identical(
		object = unname(maType),
		expected = seq_along(maType) - 1L
	)
})

## check that no Moving Average is added
## or removed without updating the codes
testthat::test_that(desc = "Every Moving Average has a code", code = {
	testthat::expect_setequal(
		object = moving_averages,
		expected = names(codes)
	)
})

for (name in moving_averages) {
	moving_average <- get(name)

	## check the layout of the specification; the period
	## comes first and the code last, which is the order
	## the C code reads them in
	testthat::test_that(
		desc = paste(name, "returns a specification without data"),
		code = {
			specification <- moving_average()
			fields <- names(unclass(specification))

			testthat::expect_s3_class(specification, "maType")
			testthat::expect_identical(fields[length(fields)], "maType")
			testthat::expect_identical(
				object = specification$maType,
				expected = codes[[name]]
			)

			testthat::skip_if(
				name %in% c("MAMA"),
				message = "Skip column name matching for MAMA"
			)

			testthat::expect_identical(fields[1L], "timePeriod")
		}
	)

	## check that the arguments
	## are stored in the specification
	testthat::test_that(
		desc = paste(name, "stores its arguments in the specification"),
		code = {
			testthat::skip_if(
				name %in% c("MAMA"),
				message = "Skip column name matching for MAMA"
			)

			testthat::expect_identical(
				object = moving_average(timePeriod = 7)$timePeriod,
				expected = 7L
			)

			testthat::expect_identical(
				object = moving_average()$timePeriod,
				expected = as.integer(formals(moving_average)$timePeriod)
			)
		}
	)

	## check that data still returns the Moving
	## Average itself, and not a specification
	testthat::test_that(
		desc = paste(name, "returns values with data"),
		code = {
			output <- call_indicator(name, BTC)

			testthat::expect_false(inherits(output, "maType"))
			testthat::expect_equal(
				object = NROW(output),
				expected = nrow(BTC)
			)
		}
	)
}

## check against the Moving Average itself; the middle
## band of the Bollinger Bands is the Moving Average
for (name in moving_averages) {
	testthat::test_that(
		desc = paste("The specification selects", name),
		code = {
			moving_average <- get(name)

			arguments <- switch(
				name,
				MAMA = list(),
				VIDYA = list(timePeriod = 20, cmoPeriod = 15),
				list(timePeriod = 20)
			)

			band <- bollingerBands(
				BTC,
				timePeriod = 20,
				maType = moving_average()
			)$MiddleBand

			average <- do.call(moving_average, c(list(BTC), arguments))[[1L]]

			computed <- !is.na(band)

			testthat::expect_true(any(computed))
			testthat::expect_equal(
				object = band[computed],
				expected = average[computed]
			)
		}
	)
}

## check that VWMA is not a specification; it is not a
## TA_MAType, as it needs the volume next to the price,
## and used to be passed on as 'disabled'
testthat::test_that(desc = "VWMA is a Moving Average, but not a specification", code = {
	testthat::expect_error(VWMA())
	testthat::expect_error(VWMA(timePeriod = 10))

	testthat::expect_equal(
		object = nrow(VWMA(BTC)),
		expected = nrow(BTC)
	)
})
