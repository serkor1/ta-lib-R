## load Bitcoin (BTC)
## series
data(BTC, package = "talib")

## define a random series
## of periods to evaluate
## each candle
periods <- runif(
	n = nrow(BTC),
	min = 5,
	max = 10
)

## calculate the indicator
## for Bitcoin (BTC)
utils::tail(
	talib::variable_moving_average_period(
		BTC,
		periods = periods
	)
)
