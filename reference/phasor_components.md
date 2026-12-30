# Hilbert Transform - Phasor Components

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
phasor_components(x, formula, na.bridge = FALSE, ...)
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

- InPhase:

  [double](https://rdrr.io/r/base/double.html)

- Quadrature:

  [double](https://rdrr.io/r/base/double.html)

## Details

`phasor_components` is a generic S3 function that preserves the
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
[`sine_wave()`](https://serkor1.github.io/ta-lib-R/reference/sine_wave.md),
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
output <- talib::phasor_components(BTC)

## display the results
utils::tail(output)
#>                        InPhase Quadrature
#> 2024-12-26 01:00:00 -5284.6163  3630.8079
#> 2024-12-27 01:00:00 -3858.6432  4546.9577
#> 2024-12-28 01:00:00 -2709.2682  5365.0672
#> 2024-12-29 01:00:00  -192.4646  5614.1970
#> 2024-12-30 01:00:00  2110.0585   958.1654
#> 2024-12-31 01:00:00   517.1769 -4075.9341
```
