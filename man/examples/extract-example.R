## identify 'haramiCross'-patterns
## from Alphabet Inc.
patterns <- talib::haramiCross(
	x = talib::GOOGL
)

## the patterns in and of themselves
## are not of interest, other than *when*
## they occur, and how they interact with original
## series and other indicators;
##	Here we just use the OHLC-V as the point of
##  interest
head(
	talib::GOOGL[
		## extract ALL patterns
		talib::extract(patterns),
	]
)

head(
	talib::GOOGL[
		## extract bullish Harami Cross
		talib::extract(patterns, positive = TRUE),
	]
)

head(
	talib::GOOGL[
		## extract bearish Harami Cross
		talib::extract(patterns, positive = FALSE),
	]
)

## there are two helpers which are useful
## if the data is large: first() and last()
talib::GOOGL[
	## extract the first two bullish Harami Crosses
	talib::first(patterns, n = 2, positive = TRUE),
]

talib::GOOGL[
	## extract the last two bullish Harami Crosses
	talib::last(patterns, n = 2, positive = TRUE),
]
