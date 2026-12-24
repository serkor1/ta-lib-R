# Median Price

\[DESCRIPTION OF THE INDICATOR\]

## Usage

``` r
median_price(x, formula, na.bridge = FALSE, ...)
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

- MedianPrice:

  [double](https://rdrr.io/r/base/double.html)

## Details

`median_price` is a generic S3 function that preserves the
[class](https://rdrr.io/r/base/class.html) of `x` for exported methods.
Otherwise it defaults to objects that are coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html), and will return a
[list](https://rdrr.io/r/base/list.html).

## Formula

\[DESCRIPTION OF THE FORMULA\]

## See also

Other Price Transform:
[`average_deviation()`](https://serkor1.github.io/ta-lib-R/reference/average_deviation.md),
[`average_price()`](https://serkor1.github.io/ta-lib-R/reference/average_price.md),
[`heikin_ashi_candles()`](https://serkor1.github.io/ta-lib-R/reference/heikin_ashi_candles.md),
[`typical_price()`](https://serkor1.github.io/ta-lib-R/reference/typical_price.md),
[`weighted_close_price()`](https://serkor1.github.io/ta-lib-R/reference/weighted_close_price.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC) series
data(BTC, package = "talib")

## calculate the indicator
output <- talib::median_price(BTC)

## display the results
utils::tail(output)
#>                     MedianPrice
#> 2024-12-26 01:00:00    97484.49
#> 2024-12-27 01:00:00    95354.27
#> 2024-12-28 01:00:00    94781.93
#> 2024-12-29 01:00:00    94000.90
#> 2024-12-30 01:00:00    93112.63
#> 2024-12-31 01:00:00    94008.09
```
