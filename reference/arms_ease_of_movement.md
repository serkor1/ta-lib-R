# Arms Ease of Movement

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
arms_ease_of_movement(
  x,
  formula,
  timePeriod = 14,
  volumeDivisor = 10000,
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
  `~high + low + volume`.

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period. A
  positive [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

- volumeDivisor:

  ([double](https://rdrr.io/r/base/double.html)). Volume is divided by
  this before forming the box ratio. Defaults to `10000`.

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

- EaseOfMovement:

  [double](https://rdrr.io/r/base/double.html)

## Details

`arms_ease_of_movement` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Volume Indicators:
[`chaikin_accumulation_distribution_line()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_line.md),
[`chaikin_accumulation_distribution_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_oscillator.md),
[`chaikin_money_flow()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_money_flow.md),
[`elders_force_index()`](https://serkor1.github.io/ta-lib-R/reference/elders_force_index.md),
[`klinger_volume_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/klinger_volume_oscillator.md),
[`market_facilitation_index()`](https://serkor1.github.io/ta-lib-R/reference/market_facilitation_index.md),
[`negative_volume_index()`](https://serkor1.github.io/ta-lib-R/reference/negative_volume_index.md),
[`on_balance_volume()`](https://serkor1.github.io/ta-lib-R/reference/on_balance_volume.md),
[`percentage_volume_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/percentage_volume_oscillator.md),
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
output <- talib::arms_ease_of_movement(BTC)

## display the results
utils::tail(output)
#>                     EaseOfMovement
#> 2024-12-26 01:00:00       -2800550
#> 2024-12-27 01:00:00       -4310673
#> 2024-12-28 01:00:00       -5711804
#> 2024-12-29 01:00:00       -8329247
#> 2024-12-30 01:00:00      -10634061
#> 2024-12-31 01:00:00      -10605564
```
