# Bollinger Bands %B

`bollinger_bands_percent_b()` is a generic S3 function that preserves
the input [class](https://rdrr.io/r/base/class.html):
[data.frame](https://rdrr.io/r/base/data.frame.html) in,
[data.frame](https://rdrr.io/r/base/data.frame.html) out;
[matrix](https://rdrr.io/r/base/matrix.html) in,
[matrix](https://rdrr.io/r/base/matrix.html) out; `xts` in, `xts` out.
Other inputs coercible to
[data.frame](https://rdrr.io/r/base/data.frame.html) (e.g. `zoo`) are
computed on the coerced
[data.frame](https://rdrr.io/r/base/data.frame.html).

`bollinger_bands_percent_b()` also accepts a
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
bollinger_bands_percent_b(
  x,
  cols,
  timePeriod = 20,
  deviationsUp = 2,
  deviationsDown = 2,
  maType = 0,
  na.bridge = FALSE,
  ...
)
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
  consumed in formula order. Defaults to `~close`.

- timePeriod:

  ([integer](https://rdrr.io/r/base/integer.html)). Lookback period
  (window size). A positive
  [integer](https://rdrr.io/r/base/integer.html) of
  [length](https://rdrr.io/r/base/length.html) 1.

- deviationsUp:

  ([double](https://rdrr.io/r/base/double.html)). Deviation multiplier
  for upper band. Defaults to `2`.

- deviationsDown:

  ([double](https://rdrr.io/r/base/double.html)). Deviation multiplier
  for lower band. Defaults to `2`.

- maType:

  ([integer](https://rdrr.io/r/base/integer.html)). Type of Moving
  Average. Defaults to `0`
  ([SMA](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md)).
  Can also be passed as talib::SMA.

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

- PERCENTB:

  [double](https://rdrr.io/r/base/double.html)

## See also

Other Volatility Indicators:
[`average_day_range()`](https://serkor1.github.io/ta-lib-R/reference/average_day_range.md),
[`average_true_range()`](https://serkor1.github.io/ta-lib-R/reference/average_true_range.md),
[`bollinger_bandwidth()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bandwidth.md),
[`chaikins_volatility()`](https://serkor1.github.io/ta-lib-R/reference/chaikins_volatility.md),
[`mass_index()`](https://serkor1.github.io/ta-lib-R/reference/mass_index.md),
[`normalized_average_true_range()`](https://serkor1.github.io/ta-lib-R/reference/normalized_average_true_range.md),
[`relative_volatility_index()`](https://serkor1.github.io/ta-lib-R/reference/relative_volatility_index.md),
[`relative_volatility_index_refined_high_low_form()`](https://serkor1.github.io/ta-lib-R/reference/relative_volatility_index_refined_high_low_form.md),
[`rogers_satchell_volatility()`](https://serkor1.github.io/ta-lib-R/reference/rogers_satchell_volatility.md),
[`true_range()`](https://serkor1.github.io/ta-lib-R/reference/true_range.md)

## Author

Serkan Korkmaz

## Examples

``` r
## load Bitcoin (BTC)
## series
data(BTC, package = "talib")

## calculate the indicator
## for Bitcoin (BTC)
output <- talib::bollinger_bands_percent_b(BTC)

## display the results
utils::tail(output)
#>                      PERCENTB
#> 2024-12-26 01:00:00 0.1966386
#> 2024-12-27 01:00:00 0.1262672
#> 2024-12-28 01:00:00 0.2246258
#> 2024-12-29 01:00:00 0.1456293
#> 2024-12-30 01:00:00 0.1182544
#> 2024-12-31 01:00:00 0.2002325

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
     talib::bollinger_bands_percent_b
 )
}
#> Error: indicator() expected FUN to return a 'plotly' or 'gg' object, got ta_object/matrix/array.
```
