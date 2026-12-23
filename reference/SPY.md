# SPDR S&P 500 ETF (SPY)

Daily OHLCV price data for the SPDR S&P 500 ETF (SPY), covering
2023-01-01 to 2024-12-31. A widely used benchmark for U.S. equity market
performance and a common test case for technical analysis strategies.

## Usage

``` r
SPY
```

## Format

A [matrix](https://rdrr.io/r/base/matrix.html) with 501 rows and 5
columns.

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
[quantmod](https://cran.r-project.org/web//packages//quantmod/index.html).

## Examples

``` r
## Load the dataset
data(SPY, package = "talib")

## Compute Bollinger Bands on SPY
talib::bollinger_bands(SPY)
#>     UpperBand MiddleBand LowerBand
#> 1          NA         NA        NA
#> 2          NA         NA        NA
#> 3          NA         NA        NA
#> 4          NA         NA        NA
#> 5          NA         NA        NA
#> 6          NA         NA        NA
#> 7          NA         NA        NA
#> 8          NA         NA        NA
#> 9          NA         NA        NA
#> 10         NA         NA        NA
#> ...                               
#> 492  613.0824   600.8815  588.6806
#> 493  612.4663   601.6885  590.9107
#> 494  613.2155   601.4875  589.7595
#> 495  613.9388   601.2675  588.5962
#> 496  614.1579   601.1415  588.1251
#> 497  614.1925   601.1005  588.0085
#> 498  614.2781   601.2890  588.2999
#> 499  614.3093   601.3235  588.3377
#> 500  614.3693   601.1325  587.8957
#> 501  614.7724   600.4160  586.0596
```
