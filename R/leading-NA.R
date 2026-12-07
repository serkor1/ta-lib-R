## script: Leading <NA>
## objective:
##	Identify leading <NA>-values from a OHLC-V
##  or indicator series.
##	- All values are identified by column and stops
##    at the first non-leading <NA>-value.
##	- The highest count across columns is returned.
##
## description:
##	TA-Lib will return an object filled with garbage
##  for all values following a <NA>-value; get_lead() will identify
##  the highest number of missing values across all columns and offset
##  the calculation based off of it.
##
##	For a N x K series, with 4 and 8 leading <NA>-values in
##  two separate columns, the TA-Lib routine will strip the first 8
##  rows and do the calculation on the remaining.
##
##	NOTE:	The calling function will still return the same numberof rows
##			as the input series.
## source: src/leading-NA.c
## author: Serkan Korkmaz
get_lead <- function(x) {
	.Call(
		C_leading_na,
		x
	)
}
