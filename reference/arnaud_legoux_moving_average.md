# Arnaud Legoux Moving Average

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
arnaud_legoux_moving_average(
  x,
  formula,
  timePeriod = 9,
  sigma = 6,
  offset = 0.85,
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

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period. A
  positive [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

- sigma:

  ([double](https://rdrr.io/r/base/double.html)). Gaussian width
  divisor. Defaults to `6`.

- offset:

  ([double](https://rdrr.io/r/base/double.html)). Position of the peak
  weight. Defaults to `0.85`.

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

- ALMA:

  [double](https://rdrr.io/r/base/double.html)

## Details

When passed without 'x', arnaud_legoux_moving_average functions as an
'Moving Average'-specification which is used in, for example,
[stochastic](https://serkor1.github.io/ta-lib-R/reference/stochastic.md)
when constructing the smoothing lines.

When called without 'x' it will return a named list which is used for
the indicators that supports various Moving Average specifications.

`arnaud_legoux_moving_average` is a generic S3 function that preserves
the [class](https://rdrr.io/r/base/class.html) of `x` for exported
methods. Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Overlap Studies:
[`acceleration_bands()`](https://serkor1.github.io/ta-lib-R/reference/acceleration_bands.md),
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
[`variable_moving_average_period()`](https://serkor1.github.io/ta-lib-R/reference/variable_moving_average_period.md),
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
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::arnaud_legoux_moving_average(BTC)

## display the results
utils::tail(output)
#>                         ALMA
#> 2024-12-26 01:00:00 97117.94
#> 2024-12-27 01:00:00 97067.16
#> 2024-12-28 01:00:00 96393.21
#> 2024-12-29 01:00:00 95413.78
#> 2024-12-30 01:00:00 94526.23
#> 2024-12-31 01:00:00 93882.81
```
