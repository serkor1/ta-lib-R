# Evening Doji Star

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
evening_doji_star(x, formula, penetration = 0.3, na.bridge = FALSE, ...)
```

## Arguments

- x:

  A OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html).

- formula:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `4`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Defaults to
  `~open + high + low + close`.

- penetration:

  ([double](https://rdrr.io/r/base/double.html)). Penetration threshold
  for candlestick pattern recognition, expressed as a fraction of the
  candle body. A [double](https://rdrr.io/r/base/double.html) of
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

- EveningDojiStar:

  [double](https://rdrr.io/r/base/double.html)

If `options(talib.normalize = FALSE)` the values will be
[integer](https://rdrr.io/r/base/integer.html).

## Details

`evening_doji_star` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Note

The candlestick patterns recognition comes with a wide variety of
options. See
[`vignette("candlestickPatterns", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/candlestickPatterns.md)
for more details.

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Pattern Recognition:
[`abandoned_baby()`](https://serkor1.github.io/ta-lib-R/reference/abandoned_baby.md),
[`advance_block()`](https://serkor1.github.io/ta-lib-R/reference/advance_block.md),
[`belt_hold()`](https://serkor1.github.io/ta-lib-R/reference/belt_hold.md),
[`break_away()`](https://serkor1.github.io/ta-lib-R/reference/break_away.md),
[`closing_marubozu()`](https://serkor1.github.io/ta-lib-R/reference/closing_marubozu.md),
[`concealing_baby_swallow()`](https://serkor1.github.io/ta-lib-R/reference/concealing_baby_swallow.md),
[`counter_attack()`](https://serkor1.github.io/ta-lib-R/reference/counter_attack.md),
[`dark_cloud_cover()`](https://serkor1.github.io/ta-lib-R/reference/dark_cloud_cover.md),
[`doji()`](https://serkor1.github.io/ta-lib-R/reference/doji.md),
[`doji_star()`](https://serkor1.github.io/ta-lib-R/reference/doji_star.md),
[`dragonfly_doji()`](https://serkor1.github.io/ta-lib-R/reference/dragonfly_doji.md),
[`engulfing()`](https://serkor1.github.io/ta-lib-R/reference/engulfing.md),
[`evening_star()`](https://serkor1.github.io/ta-lib-R/reference/evening_star.md),
[`gaps_side_white()`](https://serkor1.github.io/ta-lib-R/reference/gaps_side_white.md),
[`gravestone_doji()`](https://serkor1.github.io/ta-lib-R/reference/gravestone_doji.md),
[`hammer()`](https://serkor1.github.io/ta-lib-R/reference/hammer.md),
[`hanging_man()`](https://serkor1.github.io/ta-lib-R/reference/hanging_man.md),
[`harami()`](https://serkor1.github.io/ta-lib-R/reference/harami.md),
[`harami_cross()`](https://serkor1.github.io/ta-lib-R/reference/harami_cross.md),
[`high_wave()`](https://serkor1.github.io/ta-lib-R/reference/high_wave.md),
[`hikkake()`](https://serkor1.github.io/ta-lib-R/reference/hikkake.md),
[`hikkake_mod()`](https://serkor1.github.io/ta-lib-R/reference/hikkake_mod.md),
[`homing_pigeon()`](https://serkor1.github.io/ta-lib-R/reference/homing_pigeon.md),
[`in_neck()`](https://serkor1.github.io/ta-lib-R/reference/in_neck.md),
[`inverted_hammer()`](https://serkor1.github.io/ta-lib-R/reference/inverted_hammer.md),
[`kicking()`](https://serkor1.github.io/ta-lib-R/reference/kicking.md),
[`kicking_by_length()`](https://serkor1.github.io/ta-lib-R/reference/kicking_by_length.md),
[`ladder_bottom()`](https://serkor1.github.io/ta-lib-R/reference/ladder_bottom.md),
[`long_legged_doji()`](https://serkor1.github.io/ta-lib-R/reference/long_legged_doji.md),
[`long_line()`](https://serkor1.github.io/ta-lib-R/reference/long_line.md),
[`marubozu()`](https://serkor1.github.io/ta-lib-R/reference/marubozu.md),
[`mat_hold()`](https://serkor1.github.io/ta-lib-R/reference/mat_hold.md),
[`matching_low()`](https://serkor1.github.io/ta-lib-R/reference/matching_low.md),
[`morning_doji_star()`](https://serkor1.github.io/ta-lib-R/reference/morning_doji_star.md),
[`morning_star()`](https://serkor1.github.io/ta-lib-R/reference/morning_star.md),
[`on_neck()`](https://serkor1.github.io/ta-lib-R/reference/on_neck.md),
[`piercing()`](https://serkor1.github.io/ta-lib-R/reference/piercing.md),
[`rickshaw_man()`](https://serkor1.github.io/ta-lib-R/reference/rickshaw_man.md),
[`rise_fall_three_methods()`](https://serkor1.github.io/ta-lib-R/reference/rise_fall_three_methods.md),
[`separating_lines()`](https://serkor1.github.io/ta-lib-R/reference/separating_lines.md),
[`shooting_star()`](https://serkor1.github.io/ta-lib-R/reference/shooting_star.md),
[`short_line()`](https://serkor1.github.io/ta-lib-R/reference/short_line.md),
[`spinning_top()`](https://serkor1.github.io/ta-lib-R/reference/spinning_top.md),
[`stalled_pattern()`](https://serkor1.github.io/ta-lib-R/reference/stalled_pattern.md),
[`stick_sandwich()`](https://serkor1.github.io/ta-lib-R/reference/stick_sandwich.md),
[`takuri()`](https://serkor1.github.io/ta-lib-R/reference/takuri.md),
[`tasuki_gap()`](https://serkor1.github.io/ta-lib-R/reference/tasuki_gap.md),
[`three_black_crows()`](https://serkor1.github.io/ta-lib-R/reference/three_black_crows.md),
[`three_identical_crows()`](https://serkor1.github.io/ta-lib-R/reference/three_identical_crows.md),
[`three_inside()`](https://serkor1.github.io/ta-lib-R/reference/three_inside.md),
[`three_line_strike()`](https://serkor1.github.io/ta-lib-R/reference/three_line_strike.md),
[`three_outside()`](https://serkor1.github.io/ta-lib-R/reference/three_outside.md),
[`three_stars_in_the_south()`](https://serkor1.github.io/ta-lib-R/reference/three_stars_in_the_south.md),
[`three_white_soldiers()`](https://serkor1.github.io/ta-lib-R/reference/three_white_soldiers.md),
[`thrusting()`](https://serkor1.github.io/ta-lib-R/reference/thrusting.md),
[`tristar()`](https://serkor1.github.io/ta-lib-R/reference/tristar.md),
[`two_crows()`](https://serkor1.github.io/ta-lib-R/reference/two_crows.md),
[`unique_three_river()`](https://serkor1.github.io/ta-lib-R/reference/unique_three_river.md),
[`upside_gap_two_crows()`](https://serkor1.github.io/ta-lib-R/reference/upside_gap_two_crows.md),
[`xside_gap_three_methods()`](https://serkor1.github.io/ta-lib-R/reference/xside_gap_three_methods.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::evening_doji_star(BTC)

## display the results
utils::tail(output)
#>                     EveningDojiStar
#> 2024-12-26 01:00:00               0
#> 2024-12-27 01:00:00               0
#> 2024-12-28 01:00:00               0
#> 2024-12-29 01:00:00               0
#> 2024-12-30 01:00:00               0
#> 2024-12-31 01:00:00               0
```
