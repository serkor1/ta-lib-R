# Mass Index

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
mass_index(x, formula, fastPeriod = 9, slowPeriod = 25, na.bridge = FALSE, ...)
```

## Arguments

- x:

  A OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html).

- formula:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `2`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Defaults to
  `~high + low`.

- fastPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of both
  exponential averages of the high-low range. Defaults to `9`.

- slowPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Number of bars the
  ratio is summed over. Defaults to `25`.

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

  Additional parameters passed into
  [model.frame](https://rdrr.io/r/stats/model.frame.html).

## Value

An (n × 1)-object of same [class](https://rdrr.io/r/base/class.html) of
x:

- MassIndex:

  [double](https://rdrr.io/r/base/double.html)

## Details

`mass_index` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Volatility Indicators:
[`average_day_range()`](https://serkor1.github.io/ta-lib-R/reference/average_day_range.md),
[`average_true_range()`](https://serkor1.github.io/ta-lib-R/reference/average_true_range.md),
[`bollinger_bands_percent_b()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands_percent_b.md),
[`bollinger_bandwidth()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bandwidth.md),
[`chaikins_volatility()`](https://serkor1.github.io/ta-lib-R/reference/chaikins_volatility.md),
[`historical_volatility()`](https://serkor1.github.io/ta-lib-R/reference/historical_volatility.md),
[`normalized_average_true_range()`](https://serkor1.github.io/ta-lib-R/reference/normalized_average_true_range.md),
[`relative_volatility_index()`](https://serkor1.github.io/ta-lib-R/reference/relative_volatility_index.md),
[`relative_volatility_index_refined_high_low_form()`](https://serkor1.github.io/ta-lib-R/reference/relative_volatility_index_refined_high_low_form.md),
[`rogers_satchell_volatility()`](https://serkor1.github.io/ta-lib-R/reference/rogers_satchell_volatility.md),
[`rolling_maximum_drawdown()`](https://serkor1.github.io/ta-lib-R/reference/rolling_maximum_drawdown.md),
[`true_range()`](https://serkor1.github.io/ta-lib-R/reference/true_range.md),
[`ulcer_index()`](https://serkor1.github.io/ta-lib-R/reference/ulcer_index.md),
[`ulcer_index_rolling_high()`](https://serkor1.github.io/ta-lib-R/reference/ulcer_index_rolling_high.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::mass_index(BTC)

## display the results
utils::tail(output)
#>                     MassIndex
#> 2024-12-26 01:00:00  25.77890
#> 2024-12-27 01:00:00  25.83596
#> 2024-12-28 01:00:00  25.80376
#> 2024-12-29 01:00:00  25.64641
#> 2024-12-30 01:00:00  25.13426
#> 2024-12-31 01:00:00  24.75906
```
