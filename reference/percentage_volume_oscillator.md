# Percentage Volume Oscillator

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
percentage_volume_oscillator(
  x,
  formula,
  fastPeriod = 12,
  slowPeriod = 26,
  maType = 1,
  na.bridge = FALSE,
  ...
)
```

## Arguments

- x:

  A univariate OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html) or a
  [double](https://rdrr.io/r/base/double.html)-[vector](https://rdrr.io/r/base/vector.html).

- formula:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `1`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Defaults to
  `~volume`.

- fastPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the fast
  MA. Defaults to `12`.

- slowPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the slow
  MA. Defaults to `26`.

- maType:

  ([integer](https://rdrr.io/r/base/integer.html)). Type of Moving
  Average. Defaults to `1`
  ([EMA](https://serkor1.github.io/ta-lib-R/reference/exponential_moving_average.md)).
  Can also be passed as talib::EMA. See
  [maType](https://serkor1.github.io/ta-lib-R/reference/maType.md) for
  the available codes.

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

- PVO:

  [double](https://rdrr.io/r/base/double.html)

## Details

`percentage_volume_oscillator` is a generic S3 function that preserves
the [class](https://rdrr.io/r/base/class.html) of `x` for exported
methods. Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[matrix](https://rdrr.io/r/base/matrix.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Volume Indicators:
[`arms_ease_of_movement()`](https://serkor1.github.io/ta-lib-R/reference/arms_ease_of_movement.md),
[`chaikin_accumulation_distribution_line()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_line.md),
[`chaikin_accumulation_distribution_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_oscillator.md),
[`chaikin_money_flow()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_money_flow.md),
[`elders_force_index()`](https://serkor1.github.io/ta-lib-R/reference/elders_force_index.md),
[`klinger_volume_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/klinger_volume_oscillator.md),
[`market_facilitation_index()`](https://serkor1.github.io/ta-lib-R/reference/market_facilitation_index.md),
[`negative_volume_index()`](https://serkor1.github.io/ta-lib-R/reference/negative_volume_index.md),
[`on_balance_volume()`](https://serkor1.github.io/ta-lib-R/reference/on_balance_volume.md),
[`positive_volume_index()`](https://serkor1.github.io/ta-lib-R/reference/positive_volume_index.md),
[`price_volume_trend()`](https://serkor1.github.io/ta-lib-R/reference/price_volume_trend.md),
[`relative_volume()`](https://serkor1.github.io/ta-lib-R/reference/relative_volume.md),
[`trading_volume()`](https://serkor1.github.io/ta-lib-R/reference/trading_volume.md),
[`volume_weighted_average_price()`](https://serkor1.github.io/ta-lib-R/reference/volume_weighted_average_price.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::percentage_volume_oscillator(BTC)

## display the results
utils::tail(output)
#>                            PVO
#> 2024-12-26 01:00:00  -9.217879
#> 2024-12-27 01:00:00  -8.880821
#> 2024-12-28 01:00:00 -13.455842
#> 2024-12-29 01:00:00 -15.321549
#> 2024-12-30 01:00:00 -11.896725
#> 2024-12-31 01:00:00 -11.765328
```
