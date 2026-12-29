# Using {talib} with {tidyverse}

[{talib}](https://github.com/serkor1/ta-lib-R/) does not contain methods
that are specific to {dplyr} or {tibble}. Each indicator is a function
that takes a \<vector\> or a \<data.frame\>, and a \<tbl_df\> inherits
from \<data.frame\>. An indicator can therefore be evaluated inside
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)
without converting the \<tbl_df\> to another class.

This article describes how indicators and candlestick patterns are added
as columns, for a single asset and for multiple assets, and the cases in
which the result is incorrect.

``` r

library(talib)
```

## Overview

There are two ways to call an indicator inside
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html),
and which one to use depends on what the indicator takes as input and
returns as output:

[TABLE]

A column is a \<vector\>, and can be passed to all indicators that take
a univariate series and return a univariate series.
[`dplyr::pick()`](https://dplyr.tidyverse.org/reference/pick.html)
returns the columns of the current group as a \<tbl_df\>, and can be
passed to all indicators; the indicator selects the columns it requires
by name, as it does for a \<data.frame\>.

An indicator that is passed a \<tbl_df\> returns a \<data.frame\>.
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)
adds each column of a \<data.frame\> as a separate column, provided that
the argument is unnamed.

> **NOTE:** See
> [`vignette("talib", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/talib.md)
> for a detailed walkthrough of the indicators and their arguments.

## Basic usage

In this section we will use the bundled Bitcoin (BTC) as a \<tbl_df\>,
with the dates stored in the `index` column (See below).

``` r

tail(
  asset_tbl <- tibble::as_tibble(
    talib::BTC,
    rownames = "index"
  )
)
#> # A tibble: 6 × 6
#>   index                 open   high    low  close volume
#>   <chr>                <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#> 1 2024-12-26 01:00:00 99356  99880. 95089. 95676.  2872.
#> 2 2024-12-27 01:00:00 95676  97388  93321. 94168.  3484.
#> 3 2024-12-28 01:00:00 94168. 95564. 94000  95121.  1333.
#> 4 2024-12-29 01:00:00 95124. 95170. 92832. 93564   2131.
#> 5 2024-12-30 01:00:00 93564  94915. 91310  92628.  4070.
#> 6 2024-12-31 01:00:00 92624. 96132  91884. 93391.  2961.
```

The column names are the lowercase OHLC-V names an indicator looks for
by default.

### Univariate output

The Relative Strength Index (RSI) takes a univariate series, and returns
a univariate series. It can be added by passing the column directly:

``` r

asset_tbl |>
  dplyr::mutate(
    RSI = talib::RSI(
      close
    )
  ) |>
  tail()
#> # A tibble: 6 × 7
#>   index                 open   high    low  close volume   RSI
#>   <chr>                <dbl>  <dbl>  <dbl>  <dbl>  <dbl> <dbl>
#> 1 2024-12-26 01:00:00 99356  99880. 95089. 95676.  2872.  46.5
#> 2 2024-12-27 01:00:00 95676  97388  93321. 94168.  3484.  43.9
#> 3 2024-12-28 01:00:00 94168. 95564. 94000  95121.  1333.  45.9
#> 4 2024-12-29 01:00:00 95124. 95170. 92832. 93564   2131.  43.1
#> 5 2024-12-30 01:00:00 93564  94915. 91310  92628.  4070.  41.5
#> 6 2024-12-31 01:00:00 92624. 96132  91884. 93391.  2961.  43.4
```

The column is passed to the C-routine as-is, and the returned \<vector\>
is assigned as-is.

### Multivariate output

The Bollinger Bands return three columns. The indicator is passed
[`dplyr::pick()`](https://dplyr.tidyverse.org/reference/pick.html), and
the argument is left unnamed:

``` r

asset_tbl |>
  dplyr::mutate(
    talib::bollinger_bands(
      dplyr::pick(dplyr::everything())
    )
  ) |>
  tail()
#> # A tibble: 6 × 9
#>   index          open   high    low  close volume UpperBand MiddleBand LowerBand
#>   <chr>         <dbl>  <dbl>  <dbl>  <dbl>  <dbl>     <dbl>      <dbl>     <dbl>
#> 1 2024-12-26 … 99356  99880. 95089. 95676.  2872.   106054.     99595.    93136.
#> 2 2024-12-27 … 95676  97388  93321. 94168.  3484.   106179.     99306.    92432.
#> 3 2024-12-28 … 94168. 95564. 94000  95121.  1333.   106051.     99003.    91954.
#> 4 2024-12-29 … 95124. 95170. 92832. 93564   2131.   106224.     98815.    91406.
#> 5 2024-12-30 … 93564  94915. 91310  92628.  4070.   106453.     98613.    90774.
#> 6 2024-12-31 … 92624. 96132  91884. 93391.  2961.   106283.     98223.    90163.
```

The names of the added columns are the names the indicator returns.

### Multivariate input

The Average True Range (ATR) and the Stochastic are examples of
indicators that take a multivariate input series (see below). These
require more than one column, and are therefore passed
[`dplyr::pick()`](https://dplyr.tidyverse.org/reference/pick.html):

``` r

asset_tbl |>
  dplyr::mutate(
    talib::ATR(
      dplyr::pick(dplyr::everything())
    ),
    talib::stochastic(
      dplyr::pick(dplyr::everything())
    )
  ) |>
  dplyr::select(
    index, close, ATR, SlowK, SlowD
  ) |>
  tail()
#> # A tibble: 6 × 5
#>   index                close   ATR SlowK SlowD
#>   <chr>                <dbl> <dbl> <dbl> <dbl>
#> 1 2024-12-26 01:00:00 95676. 4277.  76.4  63.6
#> 2 2024-12-27 01:00:00 94168. 4262.  55.2  67.2
#> 3 2024-12-28 01:00:00 95121. 4070.  31.8  54.5
#> 4 2024-12-29 01:00:00 93564  3946.  20.6  35.8
#> 5 2024-12-30 01:00:00 92628. 3922.  17.7  23.4
#> 6 2024-12-31 01:00:00 93391. 3945.  20.0  19.4
```

The indicators are called the same way inside
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)
as they are outside of it.

### Arguments and column names

All indicator-specific arguments are passed the same way as they are
outside of
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html).
The same applies to `formula`, which selects the columns that are passed
to the indicator:

``` r

asset_tbl |>
  dplyr::mutate(
    RSI21 = talib::RSI(
      close,
      timePeriod = 21L
    ),
    talib::bollinger_bands(
      dplyr::pick(dplyr::everything()),
      formula = ~open
    )
  ) |>
  dplyr::select(
    index, open, close, RSI21, UpperBand, MiddleBand, LowerBand
  ) |>
  tail()
#> # A tibble: 6 × 7
#>   index                 open  close RSI21 UpperBand MiddleBand LowerBand
#>   <chr>                <dbl>  <dbl> <dbl>     <dbl>      <dbl>     <dbl>
#> 1 2024-12-26 01:00:00 99356  95676.  51.0   106010.     99807.    93605.
#> 2 2024-12-27 01:00:00 95676  94168.  49.0   106054.     99597.    93139.
#> 3 2024-12-28 01:00:00 94168. 95121.  50.3   106180.     99307.    92434.
#> 4 2024-12-29 01:00:00 95124. 93564   48.2   106052.     99005.    91957.
#> 5 2024-12-30 01:00:00 93564  92628.  47.0   106225.     98817.    91409.
#> 6 2024-12-31 01:00:00 92624. 93391.  48.1   106454.     98615.    90776.
```

### Reducing the call

`dplyr::pick(dplyr::everything())` is the same for all indicators. The
call can be reduced by wrapping the indicator in a function with the
following signature:

``` r

indicator <- function(...) {
  talib::indicator(
    x = dplyr::pick(dplyr::everything()),
    ...
  )
}
```

Below are two representative indicators, each wrapped in a function:

[TABLE]

Each function can be passed as-is into
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html),
and takes the same arguments as the indicator it wraps:

``` r

asset_tbl |>
  dplyr::mutate(
    bollinger_bands(
      formula = ~open
    ),
    harami_cross()
  ) |>
  tail()
#> # A tibble: 6 × 10
#>   index          open   high    low  close volume UpperBand MiddleBand LowerBand
#>   <chr>         <dbl>  <dbl>  <dbl>  <dbl>  <dbl>     <dbl>      <dbl>     <dbl>
#> 1 2024-12-26 … 99356  99880. 95089. 95676.  2872.   106010.     99807.    93605.
#> 2 2024-12-27 … 95676  97388  93321. 94168.  3484.   106054.     99597.    93139.
#> 3 2024-12-28 … 94168. 95564. 94000  95121.  1333.   106180.     99307.    92434.
#> 4 2024-12-29 … 95124. 95170. 92832. 93564   2131.   106052.     99005.    91957.
#> 5 2024-12-30 … 93564  94915. 91310  92628.  4070.   106225.     98817.    91409.
#> 6 2024-12-31 … 92624. 96132  91884. 93391.  2961.   106454.     98615.    90776.
#> # ℹ 1 more variable: HaramiCross <dbl>
```

## Multiple assets

In this section I consider a \<tbl_df\> in long format; one row per
asset per day.

``` r

assets_tbl <- dplyr::bind_rows(
  BTC = tibble::as_tibble(talib::BTC),
  SPY = tibble::as_tibble(talib::SPY),
  .id = "symbol"
)

assets_tbl |>
  dplyr::count(
    symbol
  )
#> # A tibble: 2 × 2
#>   symbol     n
#>   <chr>  <int>
#> 1 BTC      366
#> 2 SPY      501
```

An indicator is calculated for each asset by adding `.by`, or by
grouping the \<tbl_df\> with
[`dplyr::group_by()`](https://dplyr.tidyverse.org/reference/group_by.html):

``` r

assets_tbl <- assets_tbl |>
  dplyr::mutate(
    RSI = talib::RSI(
      close
    ),
    .by = symbol
  )
```

The RSI has a lookback of 14, and each asset is therefore expected to
have 14 leading \<NA\>-values:

``` r

assets_tbl |>
  dplyr::summarise(
    missing = sum(is.na(RSI)),
    .by = symbol
  )
#> # A tibble: 2 × 2
#>   symbol missing
#>   <chr>    <int>
#> 1 BTC         14
#> 2 SPY         14
```

The count is 14 for both assets, which shows that the indicator is
calculated separately for each asset.

> **Warning:** Without `.by` the indicator is calculated across assets;
> the first values of SPY would be calculated from the last values of
> BTC. This does not produce a warning or an error.

### Chaining indicators

Indicators can be chained inside
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html).
Below is the RSI smoothed with a Simple Moving Average (SMA), for each
asset:

``` r

assets_tbl <- assets_tbl |>
  dplyr::mutate(
    RSISmooth = talib::SMA(
      talib::RSI(
        close
      ),
      timePeriod = 9L
    ),
    .by = symbol
  )
```

``` r

assets_tbl |>
  dplyr::slice_tail(
    n = 2,
    by = symbol
  )
#> # A tibble: 4 × 8
#>   symbol   open   high    low  close    volume   RSI RSISmooth
#>   <chr>   <dbl>  <dbl>  <dbl>  <dbl>     <dbl> <dbl>     <dbl>
#> 1 BTC    93564  94915. 91310  92628.     4070.  41.5      46.2
#> 2 BTC    92624. 96132  91884. 93391.     2961.  43.4      46.1
#> 3 SPY      598.   598.   591.   595. 64969300   47.8      49.4
#> 4 SPY      588.   592.   584.   588. 56578800   41.9      47.1
```

### Candlestick patterns

Patterns behave like indicators. All patterns require an OHLC-object,
and are therefore always passed
[`dplyr::pick()`](https://dplyr.tidyverse.org/reference/pick.html):

``` r

assets_tbl <- assets_tbl |>
  dplyr::mutate(
    talib::dojiStar(
      dplyr::pick(dplyr::everything())
    ),
    .by = symbol
  )
```

The resulting column can be used in other {dplyr} verbs like any other
column. Below is an example of counting the signals for each asset:

``` r

assets_tbl |>
  dplyr::filter(
    DojiStar != 0
  ) |>
  dplyr::count(
    symbol, DojiStar
  )
#> # A tibble: 4 × 3
#>   symbol DojiStar     n
#>   <chr>     <dbl> <int>
#> 1 BTC          -1     2
#> 2 BTC           1     2
#> 3 SPY          -1     8
#> 4 SPY           1     4
```

> **Candlestick Patterns** See
> [`vignette("candlestickPatterns", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/candlestickPatterns.md)
> for more details on how to use candlesticks.

### Missing values

The bundled Cosmos (ATOM) has missing values. `na.bridge` is passed the
same way as any other argument:

``` r

tibble::as_tibble(
  talib::ATOM,
  rownames = "index"
) |>
  dplyr::mutate(
    talib::bollinger_bands(
      dplyr::pick(dplyr::everything()),
      na.bridge = TRUE
    )
  ) |>
  dplyr::select(
    close, UpperBand, MiddleBand, LowerBand
  ) |>
  summary()
#>      close         UpperBand        MiddleBand       LowerBand     
#>  Min.   : 6.08   Min.   : 8.892   Min.   : 7.417   Min.   : 5.471  
#>  1st Qu.:10.50   1st Qu.:11.896   1st Qu.:10.334   1st Qu.: 8.133  
#>  Median :14.70   Median :17.225   Median :14.138   Median :10.205  
#>  Mean   :19.11   Mean   :21.938   Mean   :18.489   Mean   :15.040  
#>  3rd Qu.:28.14   3rd Qu.:32.051   3rd Qu.:28.319   3rd Qu.:23.771  
#>  Max.   :43.65   Max.   :44.518   Max.   :38.181   Max.   :33.310  
#>  NAs    :27      NAs    :46       NAs    :46       NAs    :46
```

> **Missing values** See
> [`vignette("missingValues", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/missingValues.md)
> for more details on how missing values are handled.

## Disclaimer

The columns are passed down to the C-routines as-is, which is a
deliberate design choice, and the \<tbl_df\> itself is not validated.
There are four cases to be aware of:

| Case | Consequence | Solution |
|----|----|----|
| The rows are not sorted by time | The indicator is calculated in the order of the rows, without a warning. | [`dplyr::arrange()`](https://dplyr.tidyverse.org/reference/arrange.html) |
| `.by` is missing for multiple assets | The indicator is calculated across assets, without a warning. | `.by = symbol` |
| The column names are not lowercase OHLC-V | Error | `formula` |
| A multivariate output is assigned to a name | Error | Leave the argument unnamed, and pass [`dplyr::pick()`](https://dplyr.tidyverse.org/reference/pick.html) |

In the first two cases the indicator is calculated without a warning or
an error, and it is the responsibility of the user to sort and group the
\<tbl_df\>. The third case is illustrated below:

``` r

try(
  asset_tbl |>
    dplyr::rename(
      Close = close
    ) |>
    dplyr::mutate(
      bollinger_bands()
    )
)
#> Error in dplyr::mutate(dplyr::rename(asset_tbl, Close = close), bollinger_bands()) : 
#>   ℹ In argument: `bollinger_bands()`.
#> Caused by error in `series.data.frame()`:
#> ! Expected to find columns 'close' similar columns found: 'Close'
```

The indicator expects to find `close`, which is now named `Close`. The
correct call is:

``` r

asset_tbl |>
  dplyr::rename(
    Close = close
  ) |>
  dplyr::mutate(
    bollinger_bands(
      formula = ~Close
    )
  ) |>
  tail()
#> # A tibble: 6 × 9
#>   index          open   high    low  Close volume UpperBand MiddleBand LowerBand
#>   <chr>         <dbl>  <dbl>  <dbl>  <dbl>  <dbl>     <dbl>      <dbl>     <dbl>
#> 1 2024-12-26 … 99356  99880. 95089. 95676.  2872.   106054.     99595.    93136.
#> 2 2024-12-27 … 95676  97388  93321. 94168.  3484.   106179.     99306.    92432.
#> 3 2024-12-28 … 94168. 95564. 94000  95121.  1333.   106051.     99003.    91954.
#> 4 2024-12-29 … 95124. 95170. 92832. 93564   2131.   106224.     98815.    91406.
#> 5 2024-12-30 … 93564  94915. 91310  92628.  4070.   106453.     98613.    90774.
#> 6 2024-12-31 … 92624. 96132  91884. 93391.  2961.   106283.     98223.    90163.
```

The fourth case occurs when an indicator with a multivariate output is
passed a column, as it then returns a \<list\> with one element per
output:

``` r

try(
  asset_tbl |>
    dplyr::mutate(
      BBANDS = talib::bollinger_bands(
        close
      )
    )
)
#> Error in dplyr::mutate(asset_tbl, BBANDS = talib::bollinger_bands(close)) : 
#>   ℹ In argument: `BBANDS = talib::bollinger_bands(close)`.
#> Caused by error:
#> ! `BBANDS` must be size 366 or 1, not 3.
```

[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)
expects a \<vector\> with one element per row, and the \<list\> has
three elements.

> **{data.table}** See [Using {talib} with
> {data.table}](https://serkor1.github.io/ta-lib-R/articles/withDataTable.md)
> for the equivalent calls with {data.table}.
