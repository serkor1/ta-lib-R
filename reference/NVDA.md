# NVIDIA Corporation (NVDA)

Daily OHLCV price data for NVIDIA Corporation (NVDA), covering
2022-01-01 to 2023-12-31. Includes a period of high volatility useful
for testing momentum and trend-following indicators.

## Usage

``` r
NVDA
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
data(NVDA, package = "talib")

## Compute MACD on NVDA
talib::moving_average_convergence_divergence(NVDA)
#>          MACD MACDSignal   MACDHist
#> 1          NA         NA         NA
#> 2          NA         NA         NA
#> 3          NA         NA         NA
#> 4          NA         NA         NA
#> 5          NA         NA         NA
#> 6          NA         NA         NA
#> 7          NA         NA         NA
#> 8          NA         NA         NA
#> 9          NA         NA         NA
#> 10         NA         NA         NA
#> ...                                
#> 492 0.4474919  0.4055263 0.04196558
#> 493 0.6093909  0.4462992 0.16309168
#> 494 0.6915581  0.4953510 0.19620708
#> 495 0.6289533  0.5220715 0.10688187
#> 496 0.6428563  0.5462284 0.09662785
#> 497 0.6336594  0.5637146 0.06994475
#> 498 0.6550501  0.5819817 0.07306838
#> 499 0.6753528  0.6006559 0.07469690
#> 500 0.6919392  0.6189126 0.07302665
#> 501 0.6970489  0.6345399 0.06250908
```
