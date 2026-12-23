## print.TA() is adapted from xts::print.xts() by Joshua M. Ulrich and Jeffrey A. Ryan
## (xts 0.14.2), used under BSD-3-Clause with the author's permission:
## https://github.com/joshuaulrich/xts/issues/446#issuecomment-7960152241
## Modified by Serkan Korkmaz, 2026-12.

#' @export
#' @family Utility
#'
#' @title Print An TA Object
#'
#' @description
#' Method for printing an TA object.
#'
#' @param x An TA object.
#' @param fmt Passed to [`format()`][base::format] to format the time index.
#' @param \dots Arguments passed to other methods.
#' @param show.rows The number of first and last rows to print if the number of
#'   rows is truncated (default 10, or `getOption("talib.print.show.rows")`).
#' @param max.rows The output will contain at most `max.rows` rows before being
#'   truncated (default 100, or `getOption("talib.print.max.rows")`).
#'
#' @return Returns `x` invisibly.
#'
#' @author Serkan Korkmaz
#'
#' @keywords print
#' @examples
#'
#' indicator <- talib:::bollingerBands(
#' 		talib::BTC
#' )
#'
#' # output is truncated and shows first and last 10 observations
#' print(indicator)
#'
#' # show the first and last 5 observations
#' print(indicator, show.rows = 5)
#'
print.TA <- function(
	x,
	fmt,
	...,
	show.rows = 10,
	max.rows = 100
) {
	## 'x' is returned as it came in
	## very important.
	input <- x

	## the <list> the indicators return becomes a
	## <data.frame> without copying its columns, so
	## 'x' has rows and columns whatever its class
	if (inherits(x, "list")) {
		x <- as.data.frame(x)
	}

	nr <- NROW(x)
	nc <- NCOL(x)

	dots <- list(...)

	if (missing(max.rows)) {
		# the user didn't specify a value; use the global option value if it's
		# set; if it's not set, use the default value
		max.rows <- getOption("talib.print.max.rows", max.rows)
	}

	# 'max' in print.default() takes precedence over 'show.rows'
	if ("max" %in% names(dots)) {
		# 'max' is the number of *elements* (not rows) to print
		if (nr < 1) {
			show.rows <- 0
		} else {
			# convert 'max' to 'show.rows'
			if (!is.null(dots$max)) {
				show.rows <- trunc(dots$max / nc)
			}
		}
	} else if (missing(show.rows)) {
		# the user didn't specify a value; use the global option value if it's
		# set; if it's not set, use the default value
		show.rows <- getOption("talib.print.show.rows", show.rows)
	}
	## only a <character> 'fmt' formats the index; anything
	## else is the default format of its class. Only date-time
	## indices use 'fmt' - <integer> and <character> indices
	## ignore it
	if (missing(fmt) || !is.character(fmt)) {
		fmt <- ""
	}

	if (!("quote" %in% names(dots))) {
		dots$quote <- FALSE
	}
	if (!("right" %in% names(dots))) {
		dots$right <- TRUE
	}

	truncated <- nr > max.rows && nr > 2 * show.rows
	rows <- seq_len(nr)

	## subset before anything is converted or formatted,
	## so the work below is on the printed rows only
	if (truncated) {
		rows <- c(seq_len(show.rows), (nr - show.rows + 1):nr)
		x <- x[rows, , drop = FALSE]
	}

	x <- as.data.frame(x)

	## rows without names are numbered by their position
	index <- attr(
		x,
		"row.names",
		TRUE
	)

	if (.row_names_info(x) < 0L) {
		index <- rows
	}

	if (truncated) {
		seq.row <- seq_len(show.rows)
		seq.col <- seq_len(nc)

		# format all the index values that will be printed,
		# so every row will have the same number of characters
		index <- format(
			index,
			format = fmt
		)
		# combine the index values with the '...' separator
		index <- c(
			index[seq.row],
			"...",
			index[-c(seq.row, utils::tail(seq.row, 1))]
		)

		# as.matrix() to ensure we have dims
		# unclass() avoids as.matrix() method dispatch
		m <- as.matrix(x)

		# convert to data.frame to format each column individually
		m <- data.frame(m[, seq.col, drop = FALSE])
		m[] <- lapply(m, format)
		m <- as.matrix(m)

		# insert blank row between top and bottom rows
		y <- rbind(
			utils::head(m, show.rows),
			rep("", nc),
			utils::tail(m, show.rows)
		)

		rownames(y) <- format(index, justify = "right")
		colnames(y) <- colnames(m[, seq.col, drop = FALSE])
	} else {
		y <- x
		dots$row.names <- format(index, format = fmt, justify = "right")
	}

	if (length(y) == 0) {
		if (!is.null(dim(x))) {
			p <- structure(
				vector(storage.mode(y)),
				dim = dim(x),
				dimnames = list(format(index), colnames(x))
			)
			print(p)
		} else {
			cat('Data:\n')
			print(vector(storage.mode(y)))
			cat('\n')
			cat('Index:\n')
			index <- index
			if (length(index) == 0) {
				print(index)
			} else {
				print(utils::str(index))
			}
		}
	} else {
		# ensure 'y' has dims and row names
		if (is.null(dim(y))) {
			y_names <- as.character(index)
			y <- matrix(y, nrow = length(y), dimnames = list(y_names, NULL))
		}
		# Create column names as column indexes.
		if (is.null(colnames(y))) {
			colnames(y) <- paste0("[,", seq_len(ncol(y)), "]")
		}

		do.call(
			"print",
			c(list(y), dots)
		)
	}

	invisible(input)
}
