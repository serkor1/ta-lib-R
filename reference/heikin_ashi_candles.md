# Heikin-Ashi Candles

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
heikin_ashi_candles(x, formula, na.bridge = FALSE, ...)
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

An (n × 4)-object of same [class](https://rdrr.io/r/base/class.html) of
x:

- HAOpen:

  [double](https://rdrr.io/r/base/double.html)

- HAHigh:

  [double](https://rdrr.io/r/base/double.html)

- HALow:

  [double](https://rdrr.io/r/base/double.html)

- HAClose:

  [double](https://rdrr.io/r/base/double.html)

## Details

`heikin_ashi_candles` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[matrix](https://rdrr.io/r/base/matrix.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Price Transform:
[`average_deviation()`](https://serkor1.github.io/ta-lib-R/reference/average_deviation.md),
[`average_price()`](https://serkor1.github.io/ta-lib-R/reference/average_price.md),
[`median_price()`](https://serkor1.github.io/ta-lib-R/reference/median_price.md),
[`typical_price()`](https://serkor1.github.io/ta-lib-R/reference/typical_price.md),
[`weighted_close_price()`](https://serkor1.github.io/ta-lib-R/reference/weighted_close_price.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::heikin_ashi_candles(BTC)

## display the results
utils::tail(output)
#>                       HAOpen   HAHigh    HALow  HAClose
#> 2024-12-26 01:00:00 97489.82 99879.98 95088.99 97500.24
#> 2024-12-27 01:00:00 97495.03 97495.03 93320.54 95138.08
#> 2024-12-28 01:00:00 96316.55 96316.55 94000.00 94713.10
#> 2024-12-29 01:00:00 95514.83 95514.83 92831.78 94172.45
#> 2024-12-30 01:00:00 94843.64 94915.26 91310.00 93104.32
#> 2024-12-31 01:00:00 93973.98 96132.00 91884.18 93507.80
```
