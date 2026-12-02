## script: Crossover
## objective:
##	Check cross_over(), cross_under() and cross_series()
##  on two straight lines that cross exactly once, so the
##  expected signal can be read off by hand
##
## author: Serkan Korkmaz

## the rising line is below the falling line up to the
## fifth observation, and above it from the sixth
rising <- as.double(1:10)
falling <- as.double(10:1)

## the first observation has nothing before it to cross
## from, so it is always missing
no_signal <- c(NA, rep(0L, 9))
crossed_over <- replace(no_signal, 6, 1L)
crossed_under <- replace(no_signal, 6, -1L)

## check that the signal is placed on the observation
## where the short series has moved above the long series,
## and that a series moving the other way gives no signal
testthat::test_that(desc = "cross_over() signals the upward crossing", code = {
	testthat::expect_identical(
		object = cross_over(rising, falling),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_over(falling, rising),
		expected = no_signal
	)
})

## check the mirror image; the downward crossing is
## signalled with a negative value
testthat::test_that(desc = "cross_under() signals the downward crossing", code = {
	testthat::expect_identical(
		object = cross_under(falling, rising),
		expected = crossed_under
	)

	testthat::expect_identical(
		object = cross_under(rising, falling),
		expected = no_signal
	)
})

## check that cross_series() reports both
## directions with the signs of the two above
testthat::test_that(desc = "cross_series() signals both crossings", code = {
	testthat::expect_identical(
		object = cross_series(rising, falling),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_series(falling, rising),
		expected = crossed_under
	)
})

## check that a single value is used as a level for the
## whole series, eg an indicator against a threshold
testthat::test_that(desc = "a single value is treated as a level", code = {
	testthat::expect_identical(
		object = cross_over(rising, 5.5),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_under(falling, 5.5),
		expected = crossed_under
	)

	testthat::expect_identical(
		object = cross_over(rising, 5.5),
		expected = cross_over(rising, rep(5.5, 10))
	)
})

## check that touching the other series on the way through
## is a crossing; the rising line equals 5 on the fifth
## observation and is above it on the sixth, and the falling
## line equals 5 on the sixth and is below it on the seventh
testthat::test_that(desc = "touching before moving through is a crossing", code = {
	testthat::expect_identical(
		object = cross_over(rising, 5),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_under(falling, 5),
		expected = replace(no_signal, 7, -1L)
	)

	testthat::expect_identical(
		object = cross_series(c(4, 5, 5, 6), 5),
		expected = c(NA, 0L, 0L, 1L)
	)
})

## check that touching without moving
## through is not a crossing
testthat::test_that(desc = "touching and turning back is not a crossing", code = {
	testthat::expect_identical(
		object = cross_series(c(4, 5, 4), 5),
		expected = c(NA, 0L, 0L)
	)

	testthat::expect_identical(
		object = cross_series(c(6, 5, 6), 5),
		expected = c(NA, 0L, 0L)
	)
})

## check that series that never cross give no signal
testthat::test_that(desc = "series that do not cross give no signal", code = {
	testthat::expect_identical(
		object = cross_series(rising, rising + 100),
		expected = no_signal
	)

	testthat::expect_identical(
		object = cross_series(rising, rising),
		expected = no_signal
	)
})

## check that <integer> series give the
## signal of the same values as <double>
testthat::test_that(desc = "<integer> series are accepted", code = {
	testthat::expect_identical(
		object = cross_over(1:10, 10:1),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_under(10:1, 1:10),
		expected = crossed_under
	)
})

## check that series of different types are compared in
## <double>; a level is often written as a whole number,
## and an <integer> series is not truncated to fit
testthat::test_that(desc = "<integer> and <double> series can be mixed", code = {
	testthat::expect_identical(
		object = cross_over(rising, 10:1),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_over(1:10, falling),
		expected = crossed_over
	)

	## the level is an <integer>
	testthat::expect_identical(
		object = cross_over(rising, 5L),
		expected = crossed_over
	)

	## the level is between two <integer> values, and
	## would be the touched 5 if it was truncated
	testthat::expect_identical(
		object = cross_over(1:10, 5.5),
		expected = crossed_over
	)

	testthat::expect_identical(
		object = cross_under(10:1, 5.5),
		expected = crossed_under
	)

	testthat::expect_identical(
		object = cross_series(1:10, falling),
		expected = crossed_over
	)
})

## check that the output lines up with the input; one
## value per observation, also for the shortest series
testthat::test_that(desc = "the output has the length of the input", code = {
	testthat::expect_length(cross_over(numeric(0), numeric(0)), 0L)
	testthat::expect_identical(cross_over(1, 2), NA_integer_)
	testthat::expect_length(cross_series(BTC$close, BTC$open), nrow(BTC))
})

## check that anything but numbers is rejected before
## it reaches the C code, which reads the values as
## they are stored
testthat::test_that(desc = "series that are not numbers are an error", code = {
	testthat::expect_error(
		cross_over(rising, "a"),
		"'longSeries' as <numeric>"
	)

	testthat::expect_error(
		cross_under(1:10, TRUE),
		"'longSeries' as <numeric>"
	)

	testthat::expect_error(
		cross_series(letters, falling)
	)
})

## check that series of different lengths are rejected
## instead of being recycled against each other
testthat::test_that(desc = "series of different lengths are an error", code = {
	testthat::expect_error(
		cross_over(rising, falling[1:3]),
		"same length"
	)
})

## check that the camelCase aliases
## are the functions themselves
testthat::test_that(desc = "the aliases are the functions themselves", code = {
	testthat::expect_identical(crossOver, cross_over)
	testthat::expect_identical(crossUnder, cross_under)
	testthat::expect_identical(crossSeries, cross_series)
})
