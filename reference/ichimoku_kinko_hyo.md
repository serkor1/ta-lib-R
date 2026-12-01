# Ichimoku Kinko Hyo

`ichimoku_kinko_hyo()` is a generic S3 function that preserves the input
[class](https://rdrr.io/r/base/class.html):
[data.frame](https://rdrr.io/r/base/data.frame.html) in,
[data.frame](https://rdrr.io/r/base/data.frame.html) out;
[matrix](https://rdrr.io/r/base/matrix.html) in,
[matrix](https://rdrr.io/r/base/matrix.html) out; `xts` in, `xts` out.
Other inputs coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html) (e.g. `zoo`) are
computed on the coerced
[data.frame](https://rdrr.io/r/base/data.frame.html).

### Handling of `NA` values

Every indicator always emits **leading `NA`s** for the initial lookback
period - positions where there is not yet enough data to produce a
result. This is separate from how `NA`s already present in the input are
handled, which is controlled by the `na.bridge` argument:

- `na.bridge = FALSE` (default):

  The input is passed to the underlying TA-Lib C routine as-is. Because
  most indicators smooth across time (EMA, RSI, MACD, Bollinger Bands,
  ...), a single `NA` in the input typically propagates forward and
  **poisons every subsequent value** - it is common for one missing
  observation to produce an output that is entirely `NA` from that
  position onward. This mode is the right choice when you want to *see*
  the missing data in the output rather than silently compute around it.

- `na.bridge = TRUE`:

  `NA` rows are stripped from the input before the C routine runs; the
  indicator is computed on the resulting dense series; results are then
  re-expanded to the original length with `NA` inserted at every
  position the input had `NA`. Output length always matches input
  length, so the result can be joined back to the source `data.frame` by
  row.

  **Consequence to understand before enabling:** bridging causes the
  indicator to treat non-consecutive observations as consecutive. A
  14-period RSI with `na.bridge = TRUE` over a series containing a
  month-long gap will compute using 14 observations that span several
  real-world months as if they were 14 adjacent trading days. For sparse
  missing values (e.g. a single missing tick) this is harmless; for
  clustered gaps (e.g. a delisted period, a weekend encoded as `NA`) the
  output is correctly aligned *by position* but economically meaningless
  across the gap. Inspect gap structure with `which(is.na(x))` before
  enabling on low-quality time series.

## Usage

``` r
ichimoku_kinko_hyo(
  x,
  cols,
  tenkanPeriod = 9,
  kijunPeriod = 26,
  senkouBPeriod = 52,
  na.bridge = FALSE,
  ...
)
```

## Arguments

- x:

  An OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html).

- cols:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `2`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). For `xts`
  input each formula variable is matched against the column names
  directly - exact matches first, then quantmod-style suffix matches
  (`close` matches `TICKER.Close`), case-insensitively - and columns are
  consumed in formula order. Defaults to `~high + low`.

- tenkanPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the
  conversion line. Defaults to `9`.

- kijunPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the base
  line, and the forward shift of the two spans. Defaults to `26`.

- senkouBPeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Period of the second
  leading span. Defaults to `52`.

- na.bridge:

  ([logical](https://rdrr.io/r/base/logical.html)). A
  [logical](https://rdrr.io/r/base/logical.html) of
  [length](https://rdrr.io/r/base/length.html) 1.
  [FALSE](https://rdrr.io/r/base/logical.html) by default. When
  [FALSE](https://rdrr.io/r/base/logical.html), input `NA`s propagate
  through the TA-Lib C routine (most indicators will fill the remaining
  output with `NA`). When [TRUE](https://rdrr.io/r/base/logical.html),
  input `NA` rows are stripped before computation and re-inserted at the
  original positions in the output, causing the indicator to treat
  non-consecutive non-`NA` observations as if they were adjacent — see
  the **Handling of `NA` values** section above for the consequences.

- ...:

  Additional parameters passed into
  [model.frame](https://rdrr.io/r/stats/model.frame.html). Unused for
  `xts` input (a warning is emitted when supplied).

## Value

An object of same [class](https://rdrr.io/r/base/class.html) and
[length](https://rdrr.io/r/base/length.html) of `x`:

- TenkanSen:

  [double](https://rdrr.io/r/base/double.html)

- KijunSen:

  [double](https://rdrr.io/r/base/double.html)

- SenkouSpanA:

  [double](https://rdrr.io/r/base/double.html)

- SenkouSpanB:

  [double](https://rdrr.io/r/base/double.html)

## See also

Other Overlap Studies:
[`acceleration_bands()`](https://serkor1.github.io/ta-lib-R/reference/acceleration_bands.md),
[`arnaud_legoux_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/arnaud_legoux_moving_average.md),
[`bollinger_bands()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md),
[`chande_kroll_stop()`](https://serkor1.github.io/ta-lib-R/reference/chande_kroll_stop.md),
[`donchian_channels()`](https://serkor1.github.io/ta-lib-R/reference/donchian_channels.md),
[`double_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/double_exponential_moving_average.md),
[`exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/exponential_moving_average.md),
[`extended_parabolic_stop_and_reverse()`](https://serkor1.github.io/ta-lib-R/reference/extended_parabolic_stop_and_reverse.md),
[`fractal_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/fractal_adaptive_moving_average.md),
[`hull_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/hull_moving_average.md),
[`kaufman_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/kaufman_adaptive_moving_average.md),
[`keltner_channels()`](https://serkor1.github.io/ta-lib-R/reference/keltner_channels.md),
[`mcginley_dynamic()`](https://serkor1.github.io/ta-lib-R/reference/mcginley_dynamic.md),
[`mesa_adaptive_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/mesa_adaptive_moving_average.md),
[`midpoint_period()`](https://serkor1.github.io/ta-lib-R/reference/midpoint_period.md),
[`midpoint_price()`](https://serkor1.github.io/ta-lib-R/reference/midpoint_price.md),
[`parabolic_stop_and_reverse()`](https://serkor1.github.io/ta-lib-R/reference/parabolic_stop_and_reverse.md),
[`simple_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md),
[`swiss_army_knife_butterworth_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_butterworth_filter.md),
[`swiss_army_knife_gaussian_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_gaussian_filter.md),
[`t3_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/t3_exponential_moving_average.md),
[`trendline()`](https://serkor1.github.io/ta-lib-R/reference/trendline.md),
[`triangular_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/triangular_moving_average.md),
[`triple_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/triple_exponential_moving_average.md),
[`variable_index_dynamic_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/variable_index_dynamic_moving_average.md),
[`variable_moving_average_period()`](https://serkor1.github.io/ta-lib-R/reference/variable_moving_average_period.md),
[`volume_weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/volume_weighted_moving_average.md),
[`weighted_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/weighted_moving_average.md),
[`wilder_smoothed_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/wilder_smoothed_moving_average.md),
[`zero_lag_exponential_moving_average()`](https://serkor1.github.io/ta-lib-R/reference/zero_lag_exponential_moving_average.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC)
## series
data(BTC, package = "talib")

## calculate the indicator
## for Bitcoin (BTC)
output <- talib::ichimoku_kinko_hyo(BTC)

## display the results
utils::tail(output)
#>                     TenkanSen KijunSen SenkouSpanA SenkouSpanB
#> 2024-12-26 01:00:00  99324.18 99931.55    99627.86    87901.50
#> 2024-12-27 01:00:00  97441.49 99931.55    98686.52    88048.49
#> 2024-12-28 01:00:00  96004.49 99931.55    97968.02    91421.55
#> 2024-12-29 01:00:00  96128.88 99931.55    98030.21    92008.16
#> 2024-12-30 01:00:00  95594.99 99836.55    97715.77    92061.55
#> 2024-12-31 01:00:00  95594.99 99836.55    97715.77    92454.67

## visualize the indicator
## with talib::chart()
##
## see ?talib::chart or ?talib::indicator
## for more details
{
 ## chart OHLC-V
 ## series with talib::chart()
 talib::chart(BTC)

 ## chart indicator
 ## with default values
 talib::indicator(
     talib::ichimoku_kinko_hyo
 )
}
#> Error: indicator() expected FUN to return a 'plotly' or 'gg' object, got ta_object/matrix/array.
```
