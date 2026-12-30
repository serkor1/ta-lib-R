# Stochastic Momentum Index

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
stochastic_momentum_index(
  x,
  formula,
  timePeriod = 13,
  fastPeriod = 2,
  slowPeriod = 25,
  signalPeriod = 9,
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

- fastPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the second
  smoothing, applied to the first. Defaults to `2`.

- slowPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the first
  smoothing, applied to the raw momentum. Defaults to `25`.

- signalPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Smoothing for the
  signal line (period length). Defaults to `9`.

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

An (n × 2)-object of same [class](https://rdrr.io/r/base/class.html) of
x:

- SMI:

  [double](https://rdrr.io/r/base/double.html)

- SMISignal:

  [double](https://rdrr.io/r/base/double.html)

## Details

`stochastic_momentum_index` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Momentum Indicators:
[`absolute_price_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/absolute_price_oscillator.md),
[`accelerator_decelerator_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/accelerator_decelerator_oscillator.md),
[`aroon()`](https://serkor1.github.io/ta-lib-R/reference/aroon.md),
[`aroon_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/aroon_oscillator.md),
[`average_directional_movement_index()`](https://serkor1.github.io/ta-lib-R/reference/average_directional_movement_index.md),
[`average_directional_movement_index_rating()`](https://serkor1.github.io/ta-lib-R/reference/average_directional_movement_index_rating.md),
[`awesome_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/awesome_oscillator.md),
[`balance_of_power()`](https://serkor1.github.io/ta-lib-R/reference/balance_of_power.md),
[`center_of_gravity_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/center_of_gravity_oscillator.md),
[`chande_momentum_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/chande_momentum_oscillator.md),
[`choppiness_index()`](https://serkor1.github.io/ta-lib-R/reference/choppiness_index.md),
[`choppiness_index_true_range_box()`](https://serkor1.github.io/ta-lib-R/reference/choppiness_index_true_range_box.md),
[`commodity_channel_index()`](https://serkor1.github.io/ta-lib-R/reference/commodity_channel_index.md),
[`connors_relative_strength_index()`](https://serkor1.github.io/ta-lib-R/reference/connors_relative_strength_index.md),
[`coppock_curve()`](https://serkor1.github.io/ta-lib-R/reference/coppock_curve.md),
[`correlation_trend_indicator()`](https://serkor1.github.io/ta-lib-R/reference/correlation_trend_indicator.md),
[`derivative_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/derivative_oscillator.md),
[`detrended_price_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/detrended_price_oscillator.md),
[`directional_movement_index()`](https://serkor1.github.io/ta-lib-R/reference/directional_movement_index.md),
[`disparity_index()`](https://serkor1.github.io/ta-lib-R/reference/disparity_index.md),
[`ehlers_laguerre_relative_strength_index()`](https://serkor1.github.io/ta-lib-R/reference/ehlers_laguerre_relative_strength_index.md),
[`ehlers_universal_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/ehlers_universal_oscillator.md),
[`elder_ray_index()`](https://serkor1.github.io/ta-lib-R/reference/elder_ray_index.md),
[`extended_moving_average_convergence_divergence()`](https://serkor1.github.io/ta-lib-R/reference/extended_moving_average_convergence_divergence.md),
[`fast_stochastic()`](https://serkor1.github.io/ta-lib-R/reference/fast_stochastic.md),
[`fisher_transform()`](https://serkor1.github.io/ta-lib-R/reference/fisher_transform.md),
[`fixed_moving_average_convergence_divergence()`](https://serkor1.github.io/ta-lib-R/reference/fixed_moving_average_convergence_divergence.md),
[`forecast_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/forecast_oscillator.md),
[`gator_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/gator_oscillator.md),
[`internal_bar_strength()`](https://serkor1.github.io/ta-lib-R/reference/internal_bar_strength.md),
[`intraday_movement_index()`](https://serkor1.github.io/ta-lib-R/reference/intraday_movement_index.md),
[`kaufman_efficiency_ratio()`](https://serkor1.github.io/ta-lib-R/reference/kaufman_efficiency_ratio.md),
[`kdj_stochastic()`](https://serkor1.github.io/ta-lib-R/reference/kdj_stochastic.md),
[`know_sure_thing()`](https://serkor1.github.io/ta-lib-R/reference/know_sure_thing.md),
[`know_sure_thing_with_controllable_ma_type()`](https://serkor1.github.io/ta-lib-R/reference/know_sure_thing_with_controllable_ma_type.md),
[`minus_directional_indicator()`](https://serkor1.github.io/ta-lib-R/reference/minus_directional_indicator.md),
[`minus_directional_movement()`](https://serkor1.github.io/ta-lib-R/reference/minus_directional_movement.md),
[`momentum()`](https://serkor1.github.io/ta-lib-R/reference/momentum.md),
[`money_flow_index()`](https://serkor1.github.io/ta-lib-R/reference/money_flow_index.md),
[`moving_average_convergence_divergence()`](https://serkor1.github.io/ta-lib-R/reference/moving_average_convergence_divergence.md),
[`moving_average_convergence_divergence_volatility_normalised_momentum()`](https://serkor1.github.io/ta-lib-R/reference/moving_average_convergence_divergence_volatility_normalised_momentum.md),
[`percentage_price_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/percentage_price_oscillator.md),
[`plus_directional_indicator()`](https://serkor1.github.io/ta-lib-R/reference/plus_directional_indicator.md),
[`plus_directional_movement()`](https://serkor1.github.io/ta-lib-R/reference/plus_directional_movement.md),
[`premier_stochastic_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/premier_stochastic_oscillator.md),
[`psychological_line()`](https://serkor1.github.io/ta-lib-R/reference/psychological_line.md),
[`qstick()`](https://serkor1.github.io/ta-lib-R/reference/qstick.md),
[`ratio_of_change()`](https://serkor1.github.io/ta-lib-R/reference/ratio_of_change.md),
[`relative_strength_index()`](https://serkor1.github.io/ta-lib-R/reference/relative_strength_index.md),
[`schaff_trend_cycle()`](https://serkor1.github.io/ta-lib-R/reference/schaff_trend_cycle.md),
[`squeeze_momentum_and_level()`](https://serkor1.github.io/ta-lib-R/reference/squeeze_momentum_and_level.md),
[`stochastic()`](https://serkor1.github.io/ta-lib-R/reference/stochastic.md),
[`stochastic_relative_strength_index()`](https://serkor1.github.io/ta-lib-R/reference/stochastic_relative_strength_index.md),
[`triple_exponential_average()`](https://serkor1.github.io/ta-lib-R/reference/triple_exponential_average.md),
[`true_strength_index()`](https://serkor1.github.io/ta-lib-R/reference/true_strength_index.md),
[`ultimate_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/ultimate_oscillator.md),
[`unsmoothed_chande_momentum_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/unsmoothed_chande_momentum_oscillator.md),
[`vertical_horizontal_filter()`](https://serkor1.github.io/ta-lib-R/reference/vertical_horizontal_filter.md),
[`vortex_indicator()`](https://serkor1.github.io/ta-lib-R/reference/vortex_indicator.md),
[`wavetrend_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/wavetrend_oscillator.md),
[`wilder_accumulative_swing_index()`](https://serkor1.github.io/ta-lib-R/reference/wilder_accumulative_swing_index.md),
[`wilder_swing_index()`](https://serkor1.github.io/ta-lib-R/reference/wilder_swing_index.md),
[`williams_accumulation_distribution()`](https://serkor1.github.io/ta-lib-R/reference/williams_accumulation_distribution.md),
[`williams_fractal()`](https://serkor1.github.io/ta-lib-R/reference/williams_fractal.md),
[`williams_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/williams_oscillator.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::stochastic_momentum_index(BTC)

## display the results
utils::tail(output)
#>                            SMI SMISignal
#> 2024-12-26 01:00:00   4.291022 21.028320
#> 2024-12-27 01:00:00  -1.459835 16.530689
#> 2024-12-28 01:00:00  -6.618724 11.900806
#> 2024-12-29 01:00:00 -12.350318  7.050581
#> 2024-12-30 01:00:00 -17.715768  2.097312
#> 2024-12-31 01:00:00 -21.181536 -2.558458
```
