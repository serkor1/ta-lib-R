# Changelog

## talib (development version)

> Bundled TA-Lib: v0.8.5 commit
> [7755b8f](https://github.com/TA-Lib/ta-lib/tree/7755b8fd42ea75924c97fda570c84dced156275a)

### general

- The package has been relicensed from `BSD_3_clause + file LICENSE` to
  `GPL (>= 2)`. This matches the license of R itself and allows the
  package to incorporate GPL-licensed code in future releases.
- The bundled TA-Lib C library (`src/ta-lib/`) remains under its
  original BSD 3-Clause license; see `inst/COPYRIGHTS`.
- Versions released before this change remain available under the BSD
  3-Clause license.

### improvements

- All indicators are now returned with {talib} specific \<class\>;
  `c("TA", <class>)` and `c("TA_CDL", "TA", <class>)` where the latter
  are specific to candlestick patterns. The class naming follows
  upstream; all indicators have the TA\_-prefix, while the candlestick
  patterns have the TA_CDL-prefix; the ordering follows that of
  [tibble](https://tibble.tidyverse.org/) with
  `c("tbl_df", "tbl", "data.frame")`. So the last class of the vector is
  *always* the underlying class of the object. For at \<matrix\> this
  would be `c("TA", "matrix")` or `c("TA", "TA_CDL", "matrix")`. Before
  `v1.0.0` *all* derived methods, for example, `print.TA` and
  `summary.TA_CDL` should be considered experimental and subject change
  in what it outputs; but not on how it behaves.

- All indicator methods now supports `...` being passed downstream to
  the internal `series`-function which uses
  [`model.frame()`](https://rdrr.io/r/stats/model.frame.html) to subset
  and transform variable. Prior to `v0.9-7` this was, for example, not
  possible for \<xts\>-objects.

- The function signature of all exported indicator functions are now
  representative of what its role are in the calculation - the
  `formula`-argument (`cols` prior to v0.9-7) was always meant to be
  passed down to
  [`model.frame()`](https://rdrr.io/r/stats/model.frame.html) but the
  original name persisted throughout updates and development stages. But
  now it has been renamed so it follows the syntax of its downstream
  wrapping function, and base `R` naming of variables.

- All indicators now returns \<list\> instead of \<matrix\> by default.
  This has no user-facing implication for supported methods, ie.
  \<data.frame\>-, \<matrix\>- and \<xts\>-classes. The change are
  necessary since upstream introduced new indicators with mixed types.

- 13 new indicators: *Ehlers Roofing Filter*, *Squeeze Momentum and
  Level*, *Zig Zag*, *Supertrend* and more. The signature follows the
  remaining indicators.

- A print.TA()-method for all objects returned from talib::foo(); the
  design follows the print.xts()-method for \<xts\>-object and were
  originally written by Joshua M. Ulrich and Jeffrey A. Ryan who are alo
  mentioned in the DESCRIPTION. See
  [Issue](https://github.com/joshuaulrich/xts/issues/446) for a
  discussion on this.

### bug-fixes

- When passing `formula` explicitly with transformations, ie.
  `formula = ~log(open)`, are now correctly resolved so the indicator
  are calculated on `log(open)` instead of `open`. See below:

  [TABLE]

- Column names for *most* indicators were still not PascalCase. For
  example
  [`swiss_army_knife_high_pass_filter()`](https://serkor1.github.io/ta-lib-R/reference/swiss_army_knife_high_pass_filter.md)
  returned `SWAK_HP`. This is a bug for which were affecting *most*
  filters. See [issue](https://github.com/serkor1/ta-lib-R/issues/121)
  on Github for more details. All column names, where necessary, are now
  manually coded in a semi-opinionated manner - if you have better
  names, you are welcome to propose ideas.

### breaking changes

- The `cols`-argument have been renamed to `formula` without a
  deprecation period as the package is still in its pre-stable release
  cycle. It has been renamed to reflect its actual role in the calls;
  all arguments are passed through
  [`model.frame()`](https://rdrr.io/r/stats/model.frame.html) and the
  new argument name is more canonical than `cols`.

- Candlestick functions with digits in its name have been replaced with
  its corresponding words. This means that `rise_fall_3_methods`,
  `unique_3_river`, `upside_gap_2_crows`, `xside_gap_3_methods` are now
  `rise_fall_three_methods`, `unique_three_river`,
  `upside_gap_two_crows`, `xside_gap_three_methods` which also applies
  to their camelCase names. Their TA-Lib names, ie.
  `CDLRISEFALL3METHODS` etc., remains unchanged.

- \<numeric\>-methods that returns multivariate indicators like, for
  example,
  [`bollingerBands()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md)
  now returns a \<list\> instead of a \<matrix\>. This change increases
  interoperability with other packages such as `data.table`. See below:

  ``` r

  x <- data.table::as.data.table(
    talib::BTC
  )

  x[
    ,
    c("UpperBand", "MiddleBand", "LowerBand") := talib::bollinger_bands(
      open
    ),
  ]
  ```

## version 0.9-6

CRAN release: 2026-12-17

> Bundled TA-Lib: v0.8.5 commit
> [3d34b29](https://github.com/TA-Lib/ta-lib/tree/3d34b29d9d4cec75f3cf7aefc6be07133a2b5153)

### improvements

- 80 new indicators; *donchian channels*, *MACD-V, Volatility Normalized
  Momentum* and *Vortex* to name a few. All indicators follows the same
  signature as before.

- Leading \<NA\>-handling have been improved. All indicators now count
  leading \<NA\>-values from the input values themselves, instead of the
  `attribute`. This improvement will only be noticed by users who chain
  the indcators, and are working with irregular data.

- Candestick pattern output are now consistent with the remaining
  indicators. Columns are now named `DojiStar` instead of `CDLDOJISTAR`.
  This change is also listed under breaking changes.

- The vignettes have been updated, rewritten and polished. They should
  now be more concise, accessible and digestable. Each vignette can be
  read independently of eachother, but starting with
  [`vignette("talib", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/talib.md)
  is recommended.

- The signature of *all* moving average functions have been streamlined
  so it follows the same pattern as the remaining indicators.

  [TABLE]

- Re-arranged indicator-level documentation. All functionality have been
  moved to the details sections, and repeated documentation have been
  deferred to vignettes for more details.

  - For the time being placeholders have been added to description and
    formula tags. The goal is introduce indicator-specific descriptions
    and equations. Until a proper source of these descriptions have been
    identified, these placeholders will persist until the stable
    release.

- Moving Average types are now consecutive integers, and documented in
  [`?maType`](https://serkor1.github.io/ta-lib-R/reference/maType.md).
  The new exported `maType` holds the code of each Moving Average,
  running from `0` the number of available MATypes from TA-Lib; so a
  type can be passed as a moving average specification, by name or as an
  integer:

  ``` r

  ## the following calls are equivalent
  talib::bollinger_bands(talib::BTC, maType = talib::RMA())
  talib::bollinger_bands(talib::BTC, maType = talib::maType[["RMA"]])
  talib::bollinger_bands(talib::BTC, maType = 11)
  ```

  The codes are *not* the values of `TA_MAType` in TA-Lib, which skips
  `10` and `11`; each code is mapped to its TA-Lib counterpart
  internally. A code outside `0` to `14` is now an error.

### breaking changes

- Candestick pattern output are now consistent with the remaining
  indicators. Columns are now named `DojiStar` instead of `CDLDOJISTAR`.
  If your setup currently calls columns by name, it will fail because
  `pattern$CDLDOJISTAR` will produce a `NULL` instead of a \<numeric\>
  vector.

- The entire charting interface have been remove with any deprecation
  warning. First, the API did not work as intended; the idea was to get
  the same behaviour as using `R` baseplot but this is simply not
  possible with {ggplot2} or {plotly}. Second, while it did “work” it
  introduced a maintanance overhead on each upstream release and even
  small refinements in the underlying behaviour triggers a *wide* range
  of changes to the charting API. As a solo-maintainer, even with
  AI-assistance, it becomes tedious and unmanagable becauce even if AI
  can introduce the fixes without any issues, it still requires *a lot*
  of effort review and validate. Third, the whole idea of this project
  was to make a light-weight and near dependency free R package; adding
  two packages is counter to that goal especially considering the
  downstream depedencies. Fourth, {talib} is still not in a stable
  release phase so it makes sense to just rip the bandaid off instead of
  prolonging the process; using {quantmod} instead of the built-in
  charting functionality shouldn’t require a lot of recoding after the
  introduction of \<xts\>-methods from v0.9-3.

  **NOTE:** If there is demand for it, the charting will be
  re-introduced when {talib} becomes stable. Otherwise it will at most
  be a high-level wrapper of `R` base plots.

### bug-fixes

- Phantom argument `timePeriod` in `MAMA` have been removed. The
  argument was never a part of the signature to begin with.

- The lookback of
  [`tradingVolume()`](https://serkor1.github.io/ta-lib-R/reference/trading_volume.md)
  were not implemented. The lookback of
  [`tradingVolume()`](https://serkor1.github.io/ta-lib-R/reference/trading_volume.md)
  is equal to the maximum of the passed `maType` in the list.

## version 0.9-5

CRAN release: 2026-10-12

- Fixed undefined behaviour when passing zero-length arrays to the
  underlying C routines.

## version 0.9-4

CRAN release: 2026-10-05

### bug-fixes

- Fixed mismatched C function signatures for the candle-setting reset
  and the rading-volume lookback. They were registered with the wrong
  number of arguments, which triggered `-Wlto-type-mismatch` warnings in
  CRAN’s LTO check.

## version 0.9-3

CRAN release: 2026-09-27

This version brings *many* changes to the R package. The entire code
generating backend have been rewritten so it *closely* follows the
upstream naming of parameters and it uses X-macros so it also installs
way fastert than before - but it also means that there is alot of
breaking changes. The update is a big leap towards a stable release.

### improvements

- A new function for pre-calculating the lookback-period has been
  implemented. It can be used as follows:

``` r

talib::lookback(
  FUN        = talib::SMA,
  timePeriod = 10,
  x          = talib::BTC
)
#> [1] 9
```

The function returns the required lookback for calculating the
indicator. A lookback of 0 means the indicator is computable from the
first observation
([`talib::balance_of_power()`](https://serkor1.github.io/ta-lib-R/reference/balance_of_power.md),
for example). Its use-case is customized control-flows for downstream
wrappers and/or packages that declares dependency on {talib}.

- Each calculated indicator carries a `lookback` attribute: the total
  number of leading rows that are not computed. The attribute is
  cumulative, so chaining indicators sums each stage’s lookback, and it
  is used internally to chain indicators deterministically at full input
  length:

``` r

tail(
  output <- talib::BBANDS(
    talib::SMA(
      talib::RSI(
        talib::GOOGL
      )
    )
  )
)
#>            UpperBand MiddleBand LowerBand
#> 2021-12-22  57.50571   54.51537  51.52503
#> 2021-12-23  57.26401   54.23193  51.19985
#> 2021-12-27  57.02005   53.97461  50.92918
#> 2021-12-28  56.75847   53.71577  50.67306
#> 2021-12-29  56.55065   53.47299  50.39534
#> 2021-12-30  56.40837   53.25097  50.09356

stopifnot(
  nrow(talib::GOOGL) == nrow(output)
)

attr(
  output,
  "lookback"
)
#> [1] 62
```

The chain carries RSI (14), SMA (29) and BBANDS
(19)—`attr(output, "lookback")` is their sum, the leading-NA head of the
final series. The per-indicator lookback remains available via
[`talib::lookback()`](https://serkor1.github.io/ta-lib-R/reference/lookback.md).

- The source code have been re-written so it generates the underlying
  TA-Lib wrappers using preprocessors and X-Macros, which compiles much
  faster than before.

- ***\<xts\>**-methods:*—All indicators now supports \<xts\>-objects.
  These methods are considered the primary entry point for *all*
  indicators, and can be considered stable from v1.0.0, where changes—if
  any—will be implemented gradually after a deprecation period. The
  method uses the same signature as before, see the example below:

``` r

library(xts)

tail(
  x <- talib::bollinger_bands(
    talib::GOOGL
  )
)
#>            UpperBand MiddleBand LowerBand
#> 2021-12-22  149.1432   144.4920  139.8408
#> 2021-12-23  149.2513   144.5318  139.8124
#> 2021-12-27  149.6263   144.8180  140.0097
#> 2021-12-28  149.7444   144.8758  140.0072
#> 2021-12-29  149.8398   145.1137  140.3876
#> 2021-12-30  149.7308   145.3711  141.0115

class(x)
#> [1] "xts" "zoo"
```

- ***MAVP:** Moving Average Variable Periods*—The function calculates a
  moving average with variable periods between candles. See below:

``` r

talib::variable_moving_average_period(
  x = 1:10,
  periods = c(1, 1, 1, 2, 2, 2, 3, 4, 4, 4),
  minimumPeriod = 2,
  maximumPeriod = 4
)

#> [1]  NA  NA  NA 3.5 4.5 5.5 6.0 6.5 7.5 8.5
#> attr(,"lookback")
```

- ***AVGDEV:** Averge deviation*—The function calculates the average
  deviation of a series. See below:

``` r

talib::average_deviation(
x = 1:10,
periods = c(1, 1, 1, 2, 2, 2, 3, 4, 4, 4),
timePeriod = 5
)
#>  [1]  NA  NA  NA  NA 1.2 1.2 1.2 1.2 1.2 1.2
#> attr(,"lookback")
#> [1] 4
```

- ***CMF:** Chaikin Money Flow*—The function calculates the chaikin
  money flow of HLC-V series. See below:

``` r

tail(
  talib::CMF(
    x = talib::GOOGL,
    timePeriod = 20L,
    cols = ~ high + low + close + volume
  )
)
#>                   CMF
#> 2021-12-22 0.08511277
#> 2021-12-23 0.03979116
#> 2021-12-27 0.08378773
#> 2021-12-28 0.05341346
#> 2021-12-29 0.12197905
#> 2021-12-30 0.16362414
```

- ***CMOU:** Chande Momentum Oscillator (Unsmoothed)*—This function
  calculates the unsmoothed chande momentum oscillator of a series. See
  below:

``` r

tail(
  talib::CMOU(
    x = talib::GOOGL,
    timePeriod = 20L,
    cols = ~close
  )
)
#>                 CMOU
#> 2021-12-22  1.650705
#> 2021-12-23  2.068290
#> 2021-12-27 16.093739
#> 2021-12-28  3.458882
#> 2021-12-29 15.946284
#> 2021-12-30 17.488048
```

- ***HMA:** Hull Moving Average*—This function calculates the hull
  moving average of a series. See below:

``` r

tail(
  talib::HMA(
    talib::GOOGL,
    timePeriod = 20L,
    cols = ~open
  )
)
#>                 HMA
#> 2021-12-22 143.4272
#> 2021-12-23 143.1059
#> 2021-12-27 143.3396
#> 2021-12-28 144.0303
#> 2021-12-29 144.8070
#> 2021-12-30 145.5167
```

- ***NVI:** Negative Volume Index*—This function calculates the negative
  volume index of a C-V series. See below:

``` r

tail(
  talib::NVI(
    talib::GOOGL,
    cols = ~ close + volume
  )
)
#>                 NVI
#> 2021-12-22 3087.244
#> 2021-12-23 3087.244
#> 2021-12-27 3108.047
#> 2021-12-28 3108.047
#> 2021-12-29 3107.369
#> 2021-12-30 3097.739
```

- ***PVI:** Positive Volume Index*—This function calculates the positive
  volume index of a C-V series. See below:

``` r

tail(
  talib::PVI(
    talib::GOOGL,
    cols = ~ close + volume
  )
)
#>                 PVI
#> 2021-12-22 899.3401
#> 2021-12-23 902.4205
#> 2021-12-27 902.4205
#> 2021-12-28 894.9800
#> 2021-12-29 894.9800
#> 2021-12-30 894.9800
```

- ***VWMA:** Volume Weighted Moving Average*—This function calculates
  the volume weighted moving average of a series. See below:

``` r

tail(
  talib::VWMA(
    x = talib::GOOGL,
    timePeriod = 20L,
    cols = ~ close + volume
  )
)
#>                VWMA
#> 2021-12-22 144.1797
#> 2021-12-23 144.2380
#> 2021-12-27 144.4321
#> 2021-12-28 144.4406
#> 2021-12-29 144.6905
#> 2021-12-30 144.9503
```

- All indicators have gotten a `camelCase` alias to introduce a form of
  consistency across R’s finance ecosystem and oldschool coding schemes.
  The indicators below produces the same output:

``` r

talib::bollinger_bands()
talib::BBANDS()
talib::bollingerBands()
```

Each `UPPERCASE` and `camelCase` function is an alias of its underlying
`snake_case` function, so the functions behaves the same.

### breaking changes

- **General:** All functions now follows the naming convention of
  TA-Lib. All function signatures are on the following form:

``` r

indicator(
  x,          ## unchanged
  cols,       ## unchanged
  ## additional/optional TA-Lib parameters
  ## are now camelCase mined upstream
  timePeriod, ## was 'n' before
  fooBar,     ## was 'foo_bar' or 'foobar' before
  fooBaz,     ## was 'foo_baz' or 'foobaz' before
  na.bridge = FALSE ## unchanged
)
```

This has the benefit of being transparent when comparing or reading the
source code.

- **MATypes:** Functions that used MATypes in the indicator function are
  now significantly different. See the
  [`bollinger_bands()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md)
  below:

``` r

talib::bollinger_bands(
        talib::BTC,
        timePeriod = 20,
        maType = talib::EMA()
)
```

Prior to this update, the correct call was:

``` r

talib::bollinger_bands(
        talib::BTC,
    ma = talib::EMA(n = 20)
)
```

While the above function call is aestethically pleasing, it did
introduce some ambigiuites in other calls. See, for example,
[`APO()`](https://serkor1.github.io/ta-lib-R/reference/absolute_price_oscillator.md)
(v0.9.2) below:

``` r

absolute_price_oscillator(
  x,
  cols,
  fast = 12,
  slow = 26,
  ma = SMA(n = 9),
  na.bridge = FALSE,
  ...
)
```

In this specific case the function has three different `n` - the
underlying function were discarding `n = 9` while keeping the MAType.
The new call is given as:

``` r

absolute_price_oscillator(
    x,
    cols,
    fastPeriod = 12,
    slowPeriod = 26,
    maType = 0,
    na.bridge = FALSE,
    ...
) 
```

In this call the role of each argument is *should* be clearer than
before.

- ***Moving Average (MA) signatures:***—the generic S3 signature of the
  MAs has been changed in response to the new TA-Lib (upstream) release.
  The release introduced the volume weighted moving average which uses
  the volume in its calculation. This deviates from the generic `x` +
  `timePeriod` signature, and breaks the `numeric`-method. One solution
  is to do the following:

``` r

VWMA.numeric(x, cols, timePeriod, na.bridge = FALSE, volume, ...)
```

To avoid breaking the S3 signature. However, given the importance of the
`volume`-argument and the fact that `cols` is rarely used, the signature
has been changed to accommodate future additions of MAs which take
additional series. The new signature is as follows:

``` r
foo(x, [series], timePeriod, [optional], cols, na.bridge = FALSE, ...)
```

Additional *series* (the volume) lead directly after `x`, while
additional *optional parameters* keep their place after `timePeriod`. In
the case of VWMA this becomes:

``` r

VWMA(
    x,
    volume,
    timePeriod = 30,
    cols,
    na.bridge = FALSE,
    ...
)
```

And for the remaining MAs:

``` r

foo(
    x,
    timePeriod = 30,
    cols,
    na.bridge = FALSE,
    ...
)
```

MAs with additional optional parameters retain them after `timePeriod`,
e.g. `MAMA(x, timePeriod, fastLimit, slowLimit, cols, na.bridge, ...)`
and `T3(x, timePeriod, volumeFactor, cols, na.bridge, ...)`.

The `volume`-argument is *not* required when `x` carries a volume
column: `VWMA(x)` selects it via the default formula `~close + volume`
as before. An explicitly passed vector takes precedence, in which case
only the `close`-column is required:

``` r

## volume from the 'volume'-column of x
VWMA(x)

## explicitly passed volume; only 'close' required
VWMA(x, volume = my_volume)

## fully positional on vectors
VWMA(price, volume, 20)
```

**NOTE:** passing `cols` *positionally* as the second argument no longer
works for the MAs—it has to be passed by name, ie.
`SMA(x, cols = ~open)`.

### bug-fixes

- ***CCI:** Incorrect charting*—The indicator were incorrectly
  classified as a main chart indicator—

- ***One-dimensional indicators:** incorrect return
  \<class\>*—Indicators that returns a one-dimensional indicator (MA,
  RSI, etc.) were returning a \<matrix\> or \<data.frame\> instead of
  \<numeric\>.

- ***Merged indicators:** overlapping last-values*—On the plotly
  backend, merging indicators onto one panel stacked every last-value
  label on the panel’s top-right corner. The labels are now collapsed
  into a single evenly spaced label, mirroring the merged subtitle of
  the ggplot2 backend.

- ***Merged indicators:** indistinguishable last-values*—Merged
  last-value labels used the bare output column name, so merging the
  same indicator with different parameters displayed identical labels.
  The labels now carry the full indicator specification, including its
  parameters, as the ggplot2 backend already did.

## version 0.9-2

CRAN release: 2026-05-10

### improvements

- The `configure` for UNIX have been improved and follows ‘Writing R
  Extensions’ more closely so its more robust across different operating
  systems.

- The `configure` now probes for user-installed libraries uses `pkgconf`
  and *should* locate libraries and headers installed in non-default
  PATHs.

## version 0.9-1

CRAN release: 2026-04-23

### improvements

- The `MAMA`-function now has two arguments: `fast` and `slow`, which
  controls controls the upper and lower limit of the adaptive smoothing
  factor (alpha) used in the MESA algorithm

- The `T3`-function now has the argument `vfactor` controls the
  smoothing weight of the T3-curve.

### bug-fixes

- The `stochastic_relative_strength_index`-function were recursively
  calculating the indicator.

## version 0.9-0

CRAN release: 2026-04-21

- Initial CRAN submission.
- Wraps the TA-Lib C library, providing 67 technical indicators and 61
  candlestick pattern detectors.
- Composable charting via `chart()` and `indicator()`, with both
  `plotly` (interactive) and `ggplot2` (static) backends.
- Built-in OHLCV datasets: `BTC`, `ATOM`, `NVDA`, `SPY`.
