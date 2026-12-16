## script: Lookback
## description:
##	All indicators have a foo_lookback function which is called
##  via lookback() - this functionality was mainly added for
##  https://github.com/blechturm/ledgr/issues/2.
##
##	Although it never got implemented in {ledgr} the functionality
##  *could* still be relevant for other wrappers.
for (name in indicators) {
	## test that all lookbacks
	## runs without issues
	testthat::test_that(
		desc = paste(name, "lookback function works."),
		code = {
			testthat::expect_no_condition(
				do.call(
					talib::lookback,
					list(FUN = as.name(name), x = talib::BTC)
				)
			)
		}
	)
	## test that the leading number of <NA> corresponds to the
	## pre-calculated lookback
	testthat::test_that(
		desc = paste(name, "lookback values are consistent with output."),
		code = {
			## calculate the lookback value
			lookback_value <- do.call(
				talib::lookback,
				list(FUN = as.name(name), x = talib::BTC)
			)

			## calculate the leading number of missing
			## values
			output <- call_indicator(
				name,
				x = talib::BTC
			)

			## check for equality against
			## the leading number missing values
			leading_missing_values <- leading_missing(output)
			if (name == "VOLUME") {
				leading_missing_values <- max(
					vapply(
						output,
						leading_missing,
						FUN.VALUE = integer(1L)
					)
				)
			}

			testthat::expect_equal(
				object = leading_missing_values,
				expected = lookback_value
			)

			## check for equality against
			## the the attributes
			testthat::expect_equal(
				object = attr(output, "lookback"),
				expected = lookback_value
			)
		}
	)
}
