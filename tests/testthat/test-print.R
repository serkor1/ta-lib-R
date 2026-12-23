## script: print.TA
## description:
##	A simple test on the print.TA and what it prints
##
## NOTE:
##	The snapshot has to be in order otherwise it will fail
testthat::test_that(desc = "print.TA works for all classes", code = {
	## default method: <list>
	testthat::expect_snapshot(
		x = talib:::bollinger_bands.default(
			x = talib::BTC
		)
	)

	## <data.frame>
	testthat::expect_snapshot(
		x = print(
			talib::bollingerBands(
				talib::BTC
			)
		)
	)

	## <matrix>
	testthat::expect_snapshot(
		x = print(
			talib::bollingerBands(
				talib::SPY
			)
		)
	)

	## <xts> (without loading {xts})
	testthat::expect_snapshot(
		x = print(
			talib::bollingerBands(
				talib::GOOGL
			)
		)
	)
})
