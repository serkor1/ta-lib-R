## script: Numeric input and output
## objective:
##	Check that every indicator with a <numeric> method
##  takes a plain vector and returns a plain vector for
##  a single output, a <list> with one vector per output
##  otherwise, with the same values as the <data.frame> path
##
## NOTE: the rolling statistics and trading_volume() have
##       their own interface, and their own tests
numeric_indicators <- grep(
	"^rolling_|^trading_volume$",
	methods_of("numeric"),
	value = TRUE,
	invert = TRUE
)

for (name in numeric_indicators) {
	indicator <- get(name)

	## a few indicators take a second series
	## next to the price, which has no default
	arguments <- switch(
		name,
		variable_moving_average_period = list(periods = rep(5, nrow(BTC))),
		volume_weighted_moving_average = list(volume = BTC$volume),
		list()
	)

	output <- do.call(indicator, c(list(BTC$close), arguments))

	## check that a single output returns a plain vector,
	## and that several outputs return a named <list> with
	## one vector per output; the vectors come straight from
	## C and are not copied into a <matrix>
	testthat::test_that(
		desc = paste(name, "returns a vector or a <list> for <numeric> input"),
		code = {
			if (is.list(output)) {
				testthat::expect_s3_class(output, c("TA", "list"), exact = TRUE)
				testthat::expect_gt(length(output), 1L)
				testthat::expect_false(is.null(names(output)))
				testthat::expect_true(all(vapply(
					output,
					is.numeric,
					logical(1L)
				)))
				testthat::expect_identical(
					object = unique(lengths(output, use.names = FALSE)),
					expected = nrow(BTC)
				)
			} else {
				testthat::expect_false(is.object(output))
				testthat::expect_true(is.numeric(output))
				testthat::expect_null(dim(output))
				testthat::expect_length(output, nrow(BTC))
			}
		}
	)

	## check that the values are those of the <data.frame>
	## path; the <numeric> method skips series() and passes
	## the vector straight to C
	testthat::test_that(
		desc = paste(name, "returns the same values as <data.frame> input"),
		code = {
			reference <- do.call(
				indicator,
				c(
					list(
						BTC,
						formula = if (is.null(arguments$volume)) {
							~close
						} else {
							~ close + volume
						}
					),
					arguments[setdiff(names(arguments), "volume")]
				)
			)

			testthat::expect_equal(
				object = as_numbers(output),
				expected = as_numbers(reference)
			)
		}
	)

	## check that <integer> input is accepted and gives the
	## values of the same numbers stored as <double>
	testthat::test_that(
		desc = paste(name, "accepts <integer> input"),
		code = {
			whole <- round(BTC$close)

			testthat::expect_equal(
				object = as_numbers(
					do.call(indicator, c(list(as.integer(whole)), arguments))
				),
				expected = as_numbers(
					do.call(indicator, c(list(whole), arguments))
				)
			)
		}
	)
}
