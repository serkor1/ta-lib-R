# Bitcoin (BTC)

Daily OHLCV price data for Bitcoin (BTC), denominated in USDC, covering
2024-01-01 to 2024-12-31. Useful for testing technical analysis
indicators and candlestick pattern recognition on cryptocurrency data.

## Usage

``` r
BTC
```

## Format

A [data.frame](https://rdrr.io/r/base/data.frame.html) with 366 rows and
5 columns.

- open:

  Opening price for the trading day.

- high:

  Highest price reached during the trading day.

- low:

  Lowest price reached during the trading day.

- close:

  Closing price for the trading day.

- volume:

  Total trading volume for the day.

## Source

Loaded using
[cryptoQuotes](https://cran.r-project.org/web//packages/cryptoQuotes/index.html).

## Examples

``` r
## Load the dataset
data(BTC, package = "talib")

## Compute RSI on Bitcoin closing prices
talib::relative_strength_index(BTC)
#>                          RSI
#> 2024-01-01 01:00:00       NA
#> 2024-01-02 01:00:00       NA
#> 2024-01-03 01:00:00       NA
#> 2024-01-04 01:00:00       NA
#> 2024-01-05 01:00:00       NA
#> 2024-01-06 01:00:00       NA
#> 2024-01-07 01:00:00       NA
#> 2024-01-08 01:00:00       NA
#> 2024-01-09 01:00:00       NA
#> 2024-01-10 01:00:00       NA
#>                 ...         
#> 2024-12-22 01:00:00 44.86432
#> 2024-12-23 01:00:00 44.27087
#> 2024-12-24 01:00:00 52.36024
#> 2024-12-25 01:00:00 53.80623
#> 2024-12-26 01:00:00 46.48851
#> 2024-12-27 01:00:00 43.85488
#> 2024-12-28 01:00:00 45.93888
#> 2024-12-29 01:00:00 43.12301
#> 2024-12-30 01:00:00 41.47686
#> 2024-12-31 01:00:00 43.37358
```
