# Parabolic SAR - Extended

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
extended_parabolic_stop_and_reverse(
  x,
  formula,
  startValue = 0,
  offsetOnReverse = 0,
  afInitLong = 0.02,
  afLong = 0.02,
  afMaxLong = 0.2,
  afInitShort = 0.02,
  afShort = 0.02,
  afMaxShort = 0.2,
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
  `2`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Defaults to
  `~high + low`.

- startValue:

  ([double](https://rdrr.io/r/base/double.html)). Start value and
  direction. 0 for Auto, \>0 for Long, \<0 for Short. Defaults to `0`.

- offsetOnReverse:

  ([double](https://rdrr.io/r/base/double.html)). Percent offset
  added/removed to initial stop on short/long reversal. Defaults to `0`.

- afInitLong:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  initial value for the Long direction. Defaults to `0.02`.

- afLong:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  for the Long direction. Defaults to `0.02`.

- afMaxLong:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  maximum value for the Long direction. Defaults to `0.2`.

- afInitShort:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  initial value for the Short direction. Defaults to `0.02`.

- afShort:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  for the Short direction. Defaults to `0.02`.

- afMaxShort:

  ([double](https://rdrr.io/r/base/double.html)). Acceleration Factor
  maximum value for the Short direction. Defaults to `0.2`.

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

- SAR:

  [double](https://rdrr.io/r/base/double.html)

## Details

`extended_parabolic_stop_and_reverse` is a generic S3 function that
preserves the [class](https://rdrr.io/r/base/class.html) of `x` for
exported methods. Otherwise it defaults to objects that are coercible to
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
output <- talib::extended_parabolic_stop_and_reverse(BTC)

## display the results
utils::tail(output)
#>                           SAR
#> 2024-12-26 01:00:00 -104635.2
#> 2024-12-27 01:00:00 -104134.9
#> 2024-12-28 01:00:00 -103654.7
#> 2024-12-29 01:00:00 -103193.7
#> 2024-12-30 01:00:00 -102751.1
#> 2024-12-31 01:00:00 -102064.6
```
