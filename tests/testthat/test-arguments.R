## script: Arguments
## objective:
##	Check that every numeric argument of every indicator
##  reaches the calculation; an argument that is dropped
##  on the way to C returns the default output whatever
##  the user passes
##
## author: Serkan Korkmaz

## arguments that do not change the output, and why
unresponsive <- c(
	## the shifts are a display instruction; TA-Lib
	## writes each line at the bar that computed it,
	## and a chart draws it that many bars ahead
	"ALLIGATOR$jawShift",
	"ALLIGATOR$teethShift",
	"ALLIGATOR$lipsShift",

	## the patterns do not occur in the data, so
	## there is nothing for the penetration to change
	"CDLABANDONEDBABY$penetration",
	"CDLEVENINGDOJISTAR$penetration",
	"CDLMATHOLD$penetration",

	## only used when MAMA is passed as a
	## Moving Average specification
	"MAMA$timePeriod",

	## the periods passed by call_indicator()
	## are all above the minimum
	"MAVP$minimumPeriod",

	## ignored by TA-Lib itself
	"VAR$deviations"
)

for (name in indicators) {
	numeric_arguments <- Filter(
		is.numeric,
		as.list(formals(get(name)))
	)

	for (argument in names(numeric_arguments)) {
		if (paste0(name, "$", argument) %in% unresponsive) {
			next
		}

		## check that the output changes for at least one
		## of the alternative values
		##
		## NOTE: SPY is used as it has the most
		##       candlestick patterns of the datasets
		testthat::test_that(
			desc = paste(name, "responds to", argument),
			code = {
				reference <- as_numbers(call_indicator(name, SPY))

				responds <- vapply(
					alternatives(numeric_arguments[[argument]]),
					function(value) {
						changed <- list(value)
						names(changed) <- argument

						tryCatch(
							!isTRUE(all.equal(
								as_numbers(
									do.call(
										call_indicator,
										c(list(name, SPY), changed)
									)
								),
								reference
							)),
							error = function(error) FALSE
						)
					},
					logical(1)
				)

				testthat::expect_true(any(responds))
			}
		)
	}
}
