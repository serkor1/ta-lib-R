## script: Charting
## objective:
##	Check that all chartable indicators are chartable
##  without any errors

for (name in chartable_indicators) {
	indicator_function <- get(
		x = name
	)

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
				object = talib::indicator(indicator_function)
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
				object = talib::indicator(indicator_function)
			)
		}
	)
}
