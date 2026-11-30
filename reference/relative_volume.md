# Relative Volume

`relative_volume()` is a generic S3 function that preserves the input
[class](https://rdrr.io/r/base/class.html):
[data.frame](https://rdrr.io/r/base/data.frame.html) in,
[data.frame](https://rdrr.io/r/base/data.frame.html) out;
[matrix](https://rdrr.io/r/base/matrix.html) in,
[matrix](https://rdrr.io/r/base/matrix.html) out; `xts` in, `xts` out.
Other inputs coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html) (e.g. `zoo`) are
computed on the coerced
[data.frame](https://rdrr.io/r/base/data.frame.html).

`relative_volume()` also accepts a
[double](https://rdrr.io/r/base/double.html) vector, in which case the
indicator is calculated directly without column selection. When the
result has a single column it is simplified to a
[double](https://rdrr.io/r/base/double.html) vector; otherwise the full
`n` by `k` [matrix](https://rdrr.io/r/base/matrix.html) is returned.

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
relative_volume(x, cols, timePeriod = 20, na.bridge = FALSE, ...)
```

## Arguments

- x:

  An OHLC-V series coercible to
  [data.frame](https://rdrr.io/r/base/data.frame.html). Alternatively,
  `x` may also be supplied as a
  [double](https://rdrr.io/r/base/double.html) vector.

- cols:

  ([formula](https://rdrr.io/r/stats/formula.html)). An optional
  `1`-variable [formula](https://rdrr.io/r/stats/formula.html) selecting
  columns from `x` via
  [model.frame](https://rdrr.io/r/stats/model.frame.html). For `xts`
  input each formula variable is matched against the column names
  directly - exact matches first, then quantmod-style suffix matches
  (`close` matches `TICKER.Close`), case-insensitively - and columns are
  consumed in formula order. Defaults to `~volume`.

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period
  (window size). A positive
  [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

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

- RVOL:

  [double](https://rdrr.io/r/base/double.html)

## See also

Other Volume Indicators:
[`arms_ease_of_movement()`](https://serkor1.github.io/ta-lib-R/reference/arms_ease_of_movement.md),
[`chaikin_accumulation_distribution_line()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_line.md),
[`chaikin_accumulation_distribution_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_accumulation_distribution_oscillator.md),
[`chaikin_money_flow()`](https://serkor1.github.io/ta-lib-R/reference/chaikin_money_flow.md),
[`elders_force_index()`](https://serkor1.github.io/ta-lib-R/reference/elders_force_index.md),
[`klinger_volume_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/klinger_volume_oscillator.md),
[`market_facilitation_index()`](https://serkor1.github.io/ta-lib-R/reference/market_facilitation_index.md),
[`negative_volume_index()`](https://serkor1.github.io/ta-lib-R/reference/negative_volume_index.md),
[`on_balance_volume()`](https://serkor1.github.io/ta-lib-R/reference/on_balance_volume.md),
[`percentage_volume_oscillator()`](https://serkor1.github.io/ta-lib-R/reference/percentage_volume_oscillator.md),
[`positive_volume_index()`](https://serkor1.github.io/ta-lib-R/reference/positive_volume_index.md),
[`price_volume_trend()`](https://serkor1.github.io/ta-lib-R/reference/price_volume_trend.md),
[`trading_volume()`](https://serkor1.github.io/ta-lib-R/reference/trading_volume.md),
[`volume_weighted_average_price()`](https://serkor1.github.io/ta-lib-R/reference/volume_weighted_average_price.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC)
## series
data(BTC, package = "talib")

## calculate the indicator
## for Bitcoin (BTC)
output <- talib::relative_volume(BTC)

## display the results
utils::tail(output)
#>                          RVOL
#> 2024-12-26 01:00:00 0.7791319
#> 2024-12-27 01:00:00 0.9768270
#> 2024-12-28 01:00:00 0.3655153
#> 2024-12-29 01:00:00 0.5877377
#> 2024-12-30 01:00:00 1.1709053
#> 2024-12-31 01:00:00 0.8709693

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
     talib::relative_volume
 )
}
#> Error: indicator() expected FUN to return a 'plotly' or 'gg' object, got ta_object/matrix/array.
```
