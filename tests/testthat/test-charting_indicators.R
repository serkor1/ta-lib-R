## script: Charting
## objective:
##	Check that all chartable indicators are chartable
##  without any errors

for (name in chartable_indicators) {
	indicator_function <- get(
		x = name
	)

	## the variable period moving average takes a period
	## for each observation as a second input series, which
	## has no default value; not in TA-Lib either
	add_indicator <- if (name == "variable_moving_average_period") {
		function() {
			talib::indicator(indicator_function, periods = rep(5, nrow(BTC)))
		}
	} else {
		function() {
			talib::indicator(indicator_function)
		}
	}

	## the backend is set inside each test so it is
	## restored when the test ends; chart() is called in
	## the same test because it reads the backend, and
	## its state only lives as long as the test does
	testthat::test_that(
		desc = paste(name, "can be charted using indicator() with {plotly}"),
		code = {
			testthat::skip_if_not_installed("plotly")
			local_options(talib.chart.backend = "plotly")

			chart(BTC)

			testthat::expect_no_condition(
				object = add_indicator()
			)
		}
	)

	testthat::test_that(
		desc = paste(name, "can be charted using indicator() with {ggplot2}"),
		code = {
			testthat::skip_if_not_installed("ggplot2")
			local_options(talib.chart.backend = "ggplot2")

			chart(BTC)

			testthat::expect_no_condition(
				object = add_indicator()
			)
		}
	)
}
