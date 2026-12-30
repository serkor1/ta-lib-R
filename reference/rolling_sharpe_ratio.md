# Rolling Sharpe Ratio

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
rolling_sharpe_ratio(
  x,
  timePeriod = 20,
  riskFreeRatePerBar = 0,
  annualization = 252,
  na.bridge = FALSE,
  ...
)
```

## Arguments

- x:

  ([double](https://rdrr.io/r/base/double.html)). A
  [double](https://rdrr.io/r/base/double.html) vector, or a
  single-column `xts`.

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period
  (window size). A positive
  [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

- riskFreeRatePerBar:

  ([double](https://rdrr.io/r/base/double.html)). Risk-free return per
  bar. Defaults to `0`.

- annualization:

  ([double](https://rdrr.io/r/base/double.html)). Bars per year.
  Defaults to `252`.

- na.bridge:

  ([logical](https://rdrr.io/r/base/logical.html)). A
  [logical](https://rdrr.io/r/base/logical.html) of
  [length](https://rdrr.io/r/base/length.html) 1.
  [FALSE](https://rdrr.io/r/base/logical.html) by default. If
  [TRUE](https://rdrr.io/r/base/logical.html) `NA`-values are ignored.
  See
  [`vignette("missingValues", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/missingValues.md)
  for more details.

- ...:

  Additional parameters.

## Value

A [double](https://rdrr.io/r/base/double.html) vector with the same
[length](https://rdrr.io/r/base/length.html) of `x`

## Details

`rolling_sharpe_ratio()` is a generic S3 function that preserves the
input [class](https://rdrr.io/r/base/class.html):
[double](https://rdrr.io/r/base/double.html) vector in,
[double](https://rdrr.io/r/base/double.html) vector out; single-column
`xts` in, `xts` out.

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Rolling Statistics:
[`rolling_beta()`](https://serkor1.github.io/ta-lib-R/reference/rolling_beta.md),
[`rolling_correlation()`](https://serkor1.github.io/ta-lib-R/reference/rolling_correlation.md),
[`rolling_cumulative_sum()`](https://serkor1.github.io/ta-lib-R/reference/rolling_cumulative_sum.md),
[`rolling_excess_kurtosis()`](https://serkor1.github.io/ta-lib-R/reference/rolling_excess_kurtosis.md),
[`rolling_maximum()`](https://serkor1.github.io/ta-lib-R/reference/rolling_maximum.md),
[`rolling_median()`](https://serkor1.github.io/ta-lib-R/reference/rolling_median.md),
[`rolling_minimum()`](https://serkor1.github.io/ta-lib-R/reference/rolling_minimum.md),
[`rolling_percent_rank()`](https://serkor1.github.io/ta-lib-R/reference/rolling_percent_rank.md),
[`rolling_percentile()`](https://serkor1.github.io/ta-lib-R/reference/rolling_percentile.md),
[`rolling_skewness()`](https://serkor1.github.io/ta-lib-R/reference/rolling_skewness.md),
[`rolling_sortino_ratio()`](https://serkor1.github.io/ta-lib-R/reference/rolling_sortino_ratio.md),
[`rolling_standard_deviation()`](https://serkor1.github.io/ta-lib-R/reference/rolling_standard_deviation.md),
[`rolling_sum()`](https://serkor1.github.io/ta-lib-R/reference/rolling_sum.md),
[`rolling_variance()`](https://serkor1.github.io/ta-lib-R/reference/rolling_variance.md),
[`rolling_zscore()`](https://serkor1.github.io/ta-lib-R/reference/rolling_zscore.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC)
## series
data(BTC, package = "talib")

## calculate the indicator
## Open
output <- talib::rolling_sharpe_ratio(x = BTC[[1]])

## display the results
utils::tail(output)
#> [1]  0.9247098 -1.1193681 -1.6068285 -1.6761329 -1.0603216 -1.1614574
```
