## script: Invariants
## objective:
##	Rules that every indicator has to obey regardless
##  of what it calculates. Each rule is checked for
##  every exported indicator; see helper-library.R for
##  the list and the helpers.
##
## author: Serkan Korkmaz
for (name in indicators) {
	## reference output on clean data
	reference <- call_indicator(name, BTC)
	lookback <- attr(reference, "lookback")

	## check that the lookback attribute equals the
	## number of leading rows without a value; downstream
	## indicators use the attribute to skip those rows, so
	## a wrong count shifts every chained calculation
	##
	## NOTE: VOLUME always has a value in its
	##       first column, so it is exempt
	if (name != "VOLUME") {
		testthat::test_that(
			desc = paste(name, "lookback matches the leading missing values"),
			code = {
				testthat::expect_equal(
					object = leading_missing(reference),
					expected = lookback
				)
			}
		)
	}

	## check that a column keeps having finite values
	## once it has started; a gap on clean input means
	## the output was padded or shifted incorrectly
	testthat::test_that(
		desc = paste(name, "has no gaps after the lookback"),
		code = {
			values <- as_numbers(reference)

			for (column in seq_len(ncol(values))) {
				started <- cumsum(!is.na(values[, column])) > 0

				testthat::expect_true(
					all(is.finite(values[started, column]))
				)
			}
		}
	)

	## check that na.bridge changes nothing when there
	## are no missing values; the bridge path compacts and
	## scatters the series, and must give the same result
	## as the direct path when nothing was removed
	testthat::test_that(
		desc = paste(name, "ignores na.bridge on clean data"),
		code = {
			testthat::expect_equal(
				object = as_numbers(call_indicator(
					name,
					BTC,
					na.bridge = TRUE
				)),
				expected = as_numbers(reference)
			)
		}
	)

	## check that <data.frame>, <matrix> and <xts> input
	## return the same values; the methods only differ in
	## how the output is wrapped
	testthat::test_that(
		desc = paste(name, "returns the same values for all input classes"),
		code = {
			testthat::expect_equal(
				object = as_numbers(call_indicator(name, as.matrix(BTC))),
				expected = as_numbers(reference)
			)

			testthat::skip_if_not_installed("xts")

			testthat::expect_equal(
				object = as_numbers(
					call_indicator(
						name,
						xts::xts(
							as.matrix(BTC),
							order.by = as.POSIXct(rownames(BTC))
						)
					)
				),
				expected = as_numbers(reference)
			)
		}
	)

	## check that the input is left untouched; the C code
	## reads the memory of the R object directly, so a
	## write to it would change the data of the user
	testthat::test_that(
		desc = paste(name, "does not modify its input"),
		code = {
			input <- as.matrix(BTC)
			before <- input + 0

			call_indicator(name, input)
			call_indicator(name, input, na.bridge = TRUE)

			testthat::expect_identical(
				object = input,
				expected = before
			)
		}
	)

	## check that input shorter than the lookback returns
	## missing values with the same number of rows instead
	## of failing; TA-Lib calculates nothing in that case
	testthat::test_that(
		desc = paste(name, "handles input shorter than the lookback"),
		code = {
			for (rows in unique(c(0L, min(1L, lookback), lookback))) {
				output <- as_numbers(
					call_indicator(name, BTC[seq_len(rows), ])
				)

				testthat::expect_equal(
					object = nrow(output),
					expected = rows
				)

				## NOTE: VOLUME always returns its volume column
				if (name != "VOLUME") {
					testthat::expect_true(
						all(is.na(output))
					)
				}
			}
		}
	)

	## check that the row names are carried over to the
	## output; ATOM has missing rows, which is where the
	## bridge path is most likely to misalign them
	##
	## NOTE: rolling functions return a vector
	if ("formula" %in% names(formals(get(name)))) {
		testthat::test_that(
			desc = paste(name, "preserves row names"),
			code = {
				testthat::expect_identical(
					object = rownames(call_indicator(
						name,
						ATOM,
						na.bridge = TRUE
					)),
					expected = rownames(ATOM)
				)
			}
		)
	}

	## check that the column order of the input does not
	## change the values; columns are passed to C by
	## position, so they have to be selected by name first
	testthat::test_that(
		desc = paste(name, "does not depend on column order"),
		code = {
			testthat::expect_equal(
				object = as_numbers(call_indicator(
					name,
					BTC[, rev(colnames(BTC))]
				)),
				expected = as_numbers(reference)
			)
		}
	)

	## check that the output has one row per input row,
	## with and without missing values in the input; the
	## output is meant to be bound back onto the data
	testthat::test_that(
		desc = paste(name, "returns one row per input row"),
		code = {
			for (input in list(BTC, ATOM)) {
				testthat::expect_equal(
					object = NROW(call_indicator(name, input)),
					expected = nrow(input)
				)

				testthat::expect_equal(
					object = NROW(call_indicator(
						name,
						input,
						na.bridge = TRUE
					)),
					expected = nrow(input)
				)
			}
		}
	)

	## check that the output has the class of the input,
	## so it can be used the same way as the data it
	## was calculated from
	##
	## NOTE: rolling functions take a column of a <data.frame>
	##       or <matrix>, which is a <numeric> vector
	testthat::test_that(
		desc = paste(name, "returns the class of its input"),
		code = {
			rolling <- !"formula" %in% names(formals(get(name)))

			testthat::expect_true(
				inherits(
					call_indicator(name, BTC),
					if (rolling) "numeric" else "data.frame"
				)
			)

			testthat::expect_true(
				inherits(
					call_indicator(name, as.matrix(BTC)),
					if (rolling) "numeric" else "matrix"
				)
			)

			testthat::skip_if_not_installed("xts")

			testthat::expect_true(
				inherits(
					call_indicator(
						name,
						xts::xts(
							as.matrix(BTC),
							order.by = as.POSIXct(rownames(BTC))
						)
					),
					"xts"
				)
			)
		}
	)
}

## check that chaining indicators adds their lookbacks;
## the second indicator has to skip the leading missing
## values of the first instead of calculating on them
testthat::test_that(desc = "Chained indicators accumulate the lookback", code = {
	for (input in list(BTC, as.matrix(BTC))) {
		chained <- SMA(RSI(input), formula = ~RSI)

		testthat::expect_equal(
			object = leading_missing(chained),
			expected = attr(RSI(input), "lookback") +
				attr(SMA(input), "lookback")
		)

		testthat::expect_equal(
			object = attr(chained, "lookback"),
			expected = leading_missing(chained)
		)
	}
})
