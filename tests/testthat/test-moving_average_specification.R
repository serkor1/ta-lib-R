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

## the codes of TA_MAType in TA-Lib
##
## NOTE: 10 and 11 are 'disabled' and 'default'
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
	ZLEMA = 12L,
	RMA = 13L,
	VIDYA = 14L,
	ALMA = 15L,
	SSF = 16L
)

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
			testthat::expect_identical(fields[1L], "timePeriod")
			testthat::expect_identical(fields[length(fields)], "maType")
			testthat::expect_identical(
				object = specification$maType,
				expected = codes[[name]]
			)
		}
	)

	## check that the arguments
	## are stored in the specification
	testthat::test_that(
		desc = paste(name, "stores its arguments in the specification"),
		code = {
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

## the arguments that take a Moving Average
## are named 'maType' or end on 'Ma'
##
## NOTE: VOLUME takes a list of specifications
##       and is checked in test-volume.R
for (name in setdiff(indicators, "VOLUME")) {
	arguments <- grep(
		"^maType$|Ma$",
		names(formals(get(name))),
		value = TRUE
	)

	for (argument in arguments) {
		## check that a specification selects the same Moving
		## Average as its code, and a different one than the
		## default; the specification is the documented way
		testthat::test_that(
			desc = paste(name, "takes a specification as", argument),
			code = {
				by_specification <- list(WMA())
				by_code <- list(codes[["WMA"]])
				names(by_specification) <- names(by_code) <- argument

				output <- do.call(
					call_indicator,
					c(list(name, BTC), by_specification)
				)

				testthat::expect_identical(
					object = output,
					expected = do.call(
						call_indicator,
						c(list(name, BTC), by_code)
					)
				)

				testthat::expect_false(
					isTRUE(all.equal(output, call_indicator(name, BTC)))
				)
			}
		)
	}
}

## check against the Moving Average itself; the middle
## band of the Bollinger Bands is the Moving Average
testthat::test_that(desc = "The specification selects the Moving Average", code = {
	testthat::expect_equal(
		object = BBANDS(BTC, timePeriod = 20, maType = EMA())$MiddleBand,
		expected = EMA(BTC, timePeriod = 20)$EMA
	)

	testthat::expect_equal(
		object = BBANDS(BTC, timePeriod = 20, maType = WMA())$MiddleBand,
		expected = WMA(BTC, timePeriod = 20)$WMA
	)
})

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
