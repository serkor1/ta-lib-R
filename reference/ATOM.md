# Cosmos (ATOM)

Daily OHLCV price data for Cosmos (ATOM), denominated in USDC, covering
2022-01-01 to 2022-09-29. Includes a full bear-market cycle useful for
testing candlestick pattern recognition on cryptocurrency data. 27 of
the rows are missing ([NA](https://rdrr.io/r/base/NA.html)) in all
columns.

## Usage

``` r
ATOM
```

## Format

A [data.frame](https://rdrr.io/r/base/data.frame.html) with 272 rows and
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
data(ATOM, package = "talib")

## Scan for Doji patterns on ATOM
talib::doji(ATOM)
#>                     Doji
#> 2022-01-01 01:00:00   NA
#> 2022-01-02 01:00:00   NA
#> 2022-01-03 01:00:00   NA
#> 2022-01-04 01:00:00   NA
#> 2022-01-05 01:00:00   NA
#> 2022-01-06 01:00:00   NA
#> 2022-01-07 01:00:00   NA
#> 2022-01-08 01:00:00   NA
#> 2022-01-09 01:00:00   NA
#> 2022-01-10 01:00:00   NA
#>                 ...     
#> 2022-09-20 02:00:00    0
#> 2022-09-21 02:00:00    0
#> 2022-09-22 02:00:00    0
#> 2022-09-23 02:00:00    0
#> 2022-09-24 02:00:00    0
#> 2022-09-25 02:00:00    0
#> 2022-09-26 02:00:00    0
#> 2022-09-27 02:00:00    0
#> 2022-09-28 02:00:00    0
#> 2022-09-29 02:00:00    0
```
