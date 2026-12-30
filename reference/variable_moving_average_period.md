# Moving average with variable period

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
variable_moving_average_period(
  x,
  formula,
  periods,
  minimumPeriod = 2,
  maximumPeriod = 30,
  maType = 0,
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
  `~close`.

- periods:

  ([numeric](https://rdrr.io/r/base/numeric.html)). Vector of periods,
  one per observation of the input series.

- minimumPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Value less than
  minimum will be changed to Minimum period. Defaults to `2`.

- maximumPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Value higher than
  maximum will be changed to Maximum period. Defaults to `30`.

- maType:

  ([integer](https://rdrr.io/r/base/integer.html)). Type of Moving
  Average. Defaults to `0`
  ([SMA](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md)).
  Can also be passed as talib::SMA. See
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

- MAVP:

  [double](https://rdrr.io/r/base/double.html)

## Details

`variable_moving_average_period` is a generic S3 function that preserves
the [class](https://rdrr.io/r/base/class.html) of `x` for exported
methods. Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Overlap Studies:
[`acceleration_bands()`](https://serkor1.github.io/ta-lib-R/reference/acceleration_bands.md),
[`arnaud_legoux_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/arnaud_legoux_moving_average.md),
[`bollinger_bands()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md),
[`central_pivot_range()`](https://serkor1.github.io/ta-lib-R/reference/central_pivot_range.md),
[`chande_kroll_stop()`](https://serkor1.github.io/ta-lib-R/reference/chande_kroll_stop.md),
[`chandelier_exit()`](https://serkor1.github.io/ta-lib-R/reference/chandelier_exit.md),
[`donchian_channels()`](https://serkor1.github.io/ta-lib-R/reference/donchian_channels.md),
[`double_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/double_exponential_moving_average.md),
[`ehlers_supersmoother_filter()`](https://serkor1.github.io/ta-lib-R/reference/ehlers_supersmoother_filter.md),
[`ehlers_ultimate_smoother()`](https://serkor1.github.io/ta-lib-R/reference/ehlers_ultimate_smoother.md),
[`exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/exponential_moving_average.md),
[`extended_parabolic_stop_and_reverse()`](https://serkor1.github.io/ta-lib-R/reference/extended_parabolic_stop_and_reverse.md),
[`fractal_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/fractal_adaptive_moving_average.md),
[`hull_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/hull_moving_average.md),
[`ichimoku_kinko_hyo()`](https://serkor1.github.io/ta-lib-R/reference/ichimoku_kinko_hyo.md),
[`kaufman_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/kaufman_adaptive_moving_average.md),
[`keltner_channels()`](https://serkor1.github.io/ta-lib-R/reference/keltner_channels.md),
[`mcginley_dynamic()`](https://serkor1.github.io/ta-lib-R/reference/mcginley_dynamic.md),
[`mesa_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/mesa_adaptive_moving_average.md),
[`midpoint_period()`](https://serkor1.github.io/ta-lib-R/reference/midpoint_period.md),
[`midpoint_price()`](https://serkor1.github.io/ta-lib-R/reference/midpoint_price.md),
[`moving_average_envelope()`](https://serkor1.github.io/ta-lib-R/reference/moving_average_envelope.md),
[`parabolic_stop_and_reverse()`](https://serkor1.github.io/ta-lib-R/reference/parabolic_stop_and_reverse.md),
[`simple_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md),
[`sine_weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/sine_weighted_moving_average.md),
[`supertrend()`](https://serkor1.github.io/ta-lib-R/reference/supertrend.md),
[`swiss_army_knife_butterworth_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_butterworth_filter.md),
[`swiss_army_knife_gaussian_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_gaussian_filter.md),
[`symmetrically_weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/symmetrically_weighted_moving_average.md),
[`t3_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/t3_exponential_moving_average.md),
[`trendline()`](https://serkor1.github.io/ta-lib-R/reference/trendline.md),
[`triangular_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/triangular_moving_average.md),
[`triple_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/triple_exponential_moving_average.md),
[`variable_index_dynamic_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/variable_index_dynamic_moving_average.md),
[`volume_weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/volume_weighted_moving_average.md),
[`weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/weighted_moving_average.md),
[`wilder_smoothed_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/wilder_smoothed_moving_average.md),
[`williams_alligator()`](https://serkor1.github.io/ta-lib-R/reference/williams_alligator.md),
[`zero_lag_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/zero_lag_exponential_moving_average.md),
[`zig_zag()`](https://serkor1.github.io/ta-lib-R/reference/zig_zag.md)

## Author

Serkan Korkmaz

## Examples

``` r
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
#>                         MAVP
#> 2024-12-26 01:00:00 96698.61
#> 2024-12-27 01:00:00 96413.06
#> 2024-12-28 01:00:00 96581.91
#> 2024-12-29 01:00:00 95952.91
#> 2024-12-30 01:00:00 94231.31
#> 2024-12-31 01:00:00 93774.23
```
