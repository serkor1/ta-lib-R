# Hilbert Transform - SineWave

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
sine_wave(x, formula, na.bridge = FALSE, ...)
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

- Sine:

  [double](https://rdrr.io/r/base/double.html)

- LeadSine:

  [double](https://rdrr.io/r/base/double.html)

## Details

`sine_wave` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Cycle Indicators:
[`dominant_cycle_period()`](https://serkor1.github.io/ta-lib-R/reference/dominant_cycle_period.md),
[`dominant_cycle_phase()`](https://serkor1.github.io/ta-lib-R/reference/dominant_cycle_phase.md),
[`ehlers_roofing_filter()`](https://serkor1.github.io/ta-lib-R/reference/ehlers_roofing_filter.md),
[`phasor_components()`](https://serkor1.github.io/ta-lib-R/reference/phasor_components.md),
[`swiss_army_knife_band_pass_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_band_pass_filter.md),
[`swiss_army_knife_high_pass_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_high_pass_filter.md),
[`swiss_army_knife_two_pole_high_pass_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_two_pole_high_pass_filter.md),
[`trend_cycle_mode()`](https://serkor1.github.io/ta-lib-R/reference/trend_cycle_mode.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::sine_wave(BTC)

## display the results
utils::tail(output)
#>                           Sine   LeadSine
#> 2024-12-26 01:00:00 -0.7892346 -0.1238447
#> 2024-12-27 01:00:00 -0.6049582  0.1352688
#> 2024-12-28 01:00:00 -0.2182257  0.5357555
#> 2024-12-29 01:00:00  0.1812993  0.8235866
#> 2024-12-30 01:00:00  0.3493705  0.9095904
#> 2024-12-31 01:00:00  0.4784949  0.9592506
```
