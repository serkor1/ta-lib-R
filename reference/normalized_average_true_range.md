# Normalized Average True Range

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
normalized_average_true_range(
  x,
  formula,
  timePeriod = 14,
  na.bridge = FALSE,
  ...
)
```

## Arguments

- x:

  A OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html).

- formula:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `3`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Defaults to
  `~high + low + close`.

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period. A
  positive [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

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

- NATR:

  [double](https://rdrr.io/r/base/double.html)

## Details

`normalized_average_true_range` is a generic S3 function that preserves
the [class](https://rdrr.io/r/base/class.html) of `x` for exported
methods. Otherwise it defaults to objects that are coercible to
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
[`mass_index()`](https://serkor1.github.io/ta-lib-R/reference/mass_index.md),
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
output <- talib::normalized_average_true_range(BTC)

## display the results
utils::tail(output)
#>                         NATR
#> 2024-12-26 01:00:00 4.470581
#> 2024-12-27 01:00:00 4.526269
#> 2024-12-28 01:00:00 4.278290
#> 2024-12-29 01:00:00 4.217304
#> 2024-12-30 01:00:00 4.233653
#> 2024-12-31 01:00:00 4.224036
```
