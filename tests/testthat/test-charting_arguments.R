## script: Charting arguments
## objective:
##	Check that every numeric argument of every chartable
##  indicator reaches the chart; the chart methods forward
##  the arguments on their own, so a chart can draw the
##  default while the indicator itself is correct
##
## author: Serkan Korkmaz

## the charts are drawn twice for every
## argument, which takes a few minutes
testthat::skip_on_cran()

## arguments that do not change the chart, and why
unresponsive <- c(
	## the patterns do not occur in the data, so
	## there is nothing for the penetration to change
	"abandoned_baby$penetration",
	"evening_doji_star$penetration",
	"mat_hold$penetration",

	## only used when MAMA is passed as a
	## Moving Average specification
	"mesa_adaptive_moving_average$timePeriod",

	## the periods passed below are
	## all above the minimum
	"variable_moving_average_period$minimumPeriod"
)

for (name in chartable_indicators) {
	numeric_arguments <- Filter(
		is.numeric,
		as.list(formals(get(name)))
	)

	numeric_arguments <- numeric_arguments[
		setdiff(
			names(numeric_arguments),
			sub(
				"^.*\\$",
				"",
				unresponsive[startsWith(unresponsive, paste0(name, "$"))]
			)
		)
	]

	if (length(numeric_arguments) == 0L) {
		next
	}

	for (backend in c("plotly", "ggplot2")) {
		testthat::test_that(
			desc = paste0(name, " charts its arguments with {", backend, "}"),
			code = {
				testthat::skip_if_not_installed(backend)
				local_options(talib.chart.backend = backend)

				## draw the indicator and read back what was drawn;
				## chart() is called here so drawn_values() finds
				## the chart in the frame of this function
				draw <- function(arguments = list()) {
					## the variable period moving average takes a
					## period for each observation, which has no default
					if (name == "variable_moving_average_period") {
						arguments$periods <- rep(5, nrow(SPY))
					}

					chart(SPY)

					drawn_values(
						suppressWarnings(
							do.call(
								talib::indicator,
								c(list(get(name)), arguments)
							)
						)
					)
				}

				reference <- draw()

				## check that the chart changes for at least
				## one of the alternative values of each argument
				for (argument in names(numeric_arguments)) {
					responds <- FALSE

					for (value in alternatives(numeric_arguments[[argument]])) {
						changed <- list(value)
						names(changed) <- argument

						drawn <- tryCatch(
							draw(changed),
							error = function(error) NULL
						)

						if (!is.null(drawn) && !identical(drawn, reference)) {
							responds <- TRUE
							break
						}
					}

					testthat::expect_true(responds, info = argument)
				}
			}
		)
	}
}
