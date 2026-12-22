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

## arguments for which TA-Lib rejects every generic
## alternative, and the values that are tried instead
constrained <- list(
	## the factors have to be ordered as
	## narrow <= normal <= wide
	"SQZMOM$normalFactor" = c(1.25, 1.75),

	## the same order; SPY has no narrow squeeze, so
	## the factor is raised to the normal one, which
	## turns every normal squeeze into a narrow one
	"SQZMOM$narrowFactor" = 1.5
)

for (name in indicators) {
	numeric_arguments <- Filter(
		is.numeric,
		as.list(formals(get(name)))
	)

	for (argument in names(numeric_arguments)) {
		key <- paste0(name, "$", argument)

		if (key %in% unresponsive) {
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

				## the values to try instead of the default
				values <- constrained[[key]]
				if (is.null(values)) {
					values <- alternatives(numeric_arguments[[argument]])
				}

				responds <- vapply(
					values,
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
