# Using {talib} with {data.table}

[{talib}](https://github.com/serkor1/ta-lib-R/) does not contain methods
that are specific to {data.table}. Each indicator is a function that
takes a \<vector\> or a \<data.frame\>, and a \<data.table\> inherits
from \<data.frame\>. An indicator can therefore be evaluated inside `j`
without converting the \<data.table\> to another class.

This article describes how indicators and candlestick patterns are added
by reference, for a single asset and for multiple assets, and the cases
in which the result is incorrect.

``` r

library(talib)
```

## Overview

There are two ways to call an indicator inside a \<data.table\>, and
which one to use depends on what the indicator takes as input:

[TABLE]

A column is a \<vector\>, and can be passed to all indicators that take
a univariate series. `.SD` is the \<data.table\> itself, and can be
passed to all indicators; the indicator selects the columns it requires
by name, as it does for a \<data.frame\>.

> **NOTE:** See
> [`vignette("talib", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/talib.md)
> for a detailed walkthrough of the indicators and their arguments.

## Basic usage

In this section we will use the bundled Bitcoin (BTC) as a
\<data.table\>, with the dates stored in the `index` column (See below).

``` r

tail(
  asset_data.table <- data.table::as.data.table(
    talib::BTC,
    keep.rownames = "index"
  )
)
#>                  index     open     high      low    close   volume
#>                 <char>    <num>    <num>    <num>    <num>    <num>
#> 1: 2024-12-26 01:00:00 99356.00 99879.98 95088.99 95676.01 2872.119
#> 2: 2024-12-27 01:00:00 95676.00 97388.00 93320.54 94167.77 3483.965
#> 3: 2024-12-28 01:00:00 94167.78 95563.86 94000.00 95120.76 1333.381
#> 4: 2024-12-29 01:00:00 95124.01 95170.03 92831.78 93564.00 2131.462
#> 5: 2024-12-30 01:00:00 93564.00 94915.26 91310.00 92628.01 4069.841
#> 6: 2024-12-31 01:00:00 92624.41 96132.00 91884.18 93390.63 2960.960
```

The column names are the lowercase OHLC-V names an indicator looks for
by default.

### Univariate output

The Relative Strength Index (RSI) takes a univariate series, and returns
a univariate series. It can be added by reference by passing the column
directly:

``` r

asset_data.table[
  ,
  RSI := talib::RSI(
    close
  )
  ,
]
```

``` r

tail(
  asset_data.table
)
#>                  index     open     high      low    close   volume      RSI
#>                 <char>    <num>    <num>    <num>    <num>    <num>    <num>
#> 1: 2024-12-26 01:00:00 99356.00 99879.98 95088.99 95676.01 2872.119 46.48851
#> 2: 2024-12-27 01:00:00 95676.00 97388.00 93320.54 94167.77 3483.965 43.85488
#> 3: 2024-12-28 01:00:00 94167.78 95563.86 94000.00 95120.76 1333.381 45.93888
#> 4: 2024-12-29 01:00:00 95124.01 95170.03 92831.78 93564.00 2131.462 43.12301
#> 5: 2024-12-30 01:00:00 93564.00 94915.26 91310.00 92628.01 4069.841 41.47686
#> 6: 2024-12-31 01:00:00 92624.41 96132.00 91884.18 93390.63 2960.960 43.37358
```

The column is passed to the C-routine as-is, and the returned \<vector\>
is assigned as-is.

### Multivariate output

The Bollinger Bands return three columns. If you know the output shape
of the indicator, ie. how many columns it returns, the indicator can be
passed as-is:

``` r

asset_data.table[
  ,
  c("UpperBand", "MiddleBand", "LowerBand") := talib::bollinger_bands(
    .SD
  )
  ,
]
```

``` r

tail(
  asset_data.table
)
#>                  index     open     high      low    close   volume      RSI
#>                 <char>    <num>    <num>    <num>    <num>    <num>    <num>
#> 1: 2024-12-26 01:00:00 99356.00 99879.98 95088.99 95676.01 2872.119 46.48851
#> 2: 2024-12-27 01:00:00 95676.00 97388.00 93320.54 94167.77 3483.965 43.85488
#> 3: 2024-12-28 01:00:00 94167.78 95563.86 94000.00 95120.76 1333.381 45.93888
#> 4: 2024-12-29 01:00:00 95124.01 95170.03 92831.78 93564.00 2131.462 43.12301
#> 5: 2024-12-30 01:00:00 93564.00 94915.26 91310.00 92628.01 4069.841 41.47686
#> 6: 2024-12-31 01:00:00 92624.41 96132.00 91884.18 93390.63 2960.960 43.37358
#>    UpperBand MiddleBand LowerBand
#>        <num>      <num>     <num>
#> 1:  106053.7   99594.80  93135.86
#> 2:  106179.5   99305.69  92431.90
#> 3:  106051.3   99002.74  91954.18
#> 4:  106223.8   98814.94  91406.11
#> 5:  106452.7   98613.30  90773.93
#> 6:  106283.3   98223.05  90162.77
```

If you do not know the output shape, call the indicator without `:=`:

``` r

tail(
  asset_data.table[
    ,
    talib::bollinger_bands(
      .SD
    )
    ,
  ]
)
#>     UpperBand MiddleBand LowerBand
#> 361  106053.7   99594.80  93135.86
#> 362  106179.5   99305.69  92431.90
#> 363  106051.3   99002.74  91954.18
#> 364  106223.8   98814.94  91406.11
#> 365  106452.7   98613.30  90773.93
#> 366  106283.3   98223.05  90162.77
```

This returns the indicator with its own column names, and leaves
`asset_data.table` untouched.

### Multivariate input

The Average True Range (ATR) and the Stochastic are examples of
indicators that take a multivariate input series (see below). These
require more than one column, and are therefore passed `.SD`:

[TABLE]

``` r

tail(
  asset_data.table[
    ,
    .(index, close, ATR, SlowK, SlowD)
  ]
)
#>                  index    close      ATR    SlowK    SlowD
#>                 <char>    <num>    <num>    <num>    <num>
#> 1: 2024-12-26 01:00:00 95676.01 4277.273 76.42816 63.61927
#> 2: 2024-12-27 01:00:00 94167.77 4262.287 55.20664 67.23758
#> 3: 2024-12-28 01:00:00 95120.76 4069.542 31.75598 54.46359
#> 4: 2024-12-29 01:00:00 93564.00 3945.878 20.56437 35.84233
#> 5: 2024-12-30 01:00:00 92628.01 3921.548 17.73762 23.35266
#> 6: 2024-12-31 01:00:00 93390.63 3944.853 20.00009 19.43403
```

The indicators are called the same way inside `j` as they are outside of
it.

### Arguments and column names

All indicator-specific arguments are passed the same way as they are
outside of `j`. The same goes for `formula`, which selects the columns
that are passed to the indicator:

[TABLE]

``` r

tail(
  asset_data.table[
    ,
    .(index, open, close, RSI, RSI21, RSIOpen)
  ]
)
#>                  index     open    close      RSI    RSI21  RSIOpen
#>                 <char>    <num>    <num>    <num>    <num>    <num>
#> 1: 2024-12-26 01:00:00 99356.00 95676.01 46.48851 50.98837 53.80917
#> 2: 2024-12-27 01:00:00 95676.00 94167.77 43.85488 49.00891 46.48437
#> 3: 2024-12-28 01:00:00 94167.78 95120.76 45.93888 50.28927 43.84981
#> 4: 2024-12-29 01:00:00 95124.01 93564.00 43.12301 48.21282 45.94173
#> 5: 2024-12-30 01:00:00 93564.00 92628.01 41.47686 46.98799 43.11934
#> 6: 2024-12-31 01:00:00 92624.41 93390.63 43.37358 48.11564 41.46697
```

## Multiple assets

In this section I consider a \<data.table\> in long format; one row per
asset per day.

``` r

assets_data.table <- data.table::rbindlist(
  list(
    BTC = data.table::as.data.table(talib::BTC),
    SPY = data.table::as.data.table(talib::SPY)
  ),
  idcol = "symbol"
)

assets_data.table[
  ,
  .N,
  by = symbol
]
#>    symbol     N
#>    <char> <int>
#> 1:    BTC   366
#> 2:    SPY   501
```

An indicator is calculated for each asset by adding `by`:

``` r

assets_data.table[
  ,
  RSI := talib::RSI(
    close
  )
  ,
  by = symbol
]
```

The RSI has a lookback of 14, and each asset is therefore expected to
have 14 leading \<NA\>-values:

``` r

assets_data.table[
  ,
  .(missing = sum(is.na(RSI))),
  by = symbol
]
#>    symbol missing
#>    <char>   <int>
#> 1:    BTC      14
#> 2:    SPY      14
```

The count is 14 for both assets, which shows that the indicator is
calculated separately for each asset.

> **Warning:** Without `by` the indicator is calculated across assets;
> the first values of SPY would be calculated from the last values of
> BTC. This does not produce a warning or an error.

### Chaining indicators

Indicators can be chained inside `j`. Below is the RSI smoothed with a
Simple Moving Average (SMA), for each asset:

``` r

assets_data.table[
  ,
  RSISmooth := talib::SMA(
    talib::RSI(
      close
    ),
    timePeriod = 9L
  )
  ,
  by = symbol
]
```

Several indicators can be added in one pass by using the functional form
of `:=`:

``` r

assets_data.table[
  ,
  `:=`(
    ATR = talib::ATR(.SD)[[1]],
    SMA = talib::SMA(close)
  )
  ,
  by = symbol
]
```

``` r

assets_data.table[
  ,
  tail(.SD, 2),
  by = symbol
]
#>    symbol     open     high      low    close       volume      RSI RSISmooth
#>    <char>    <num>    <num>    <num>    <num>        <num>    <num>     <num>
#> 1:    BTC 93564.00 94915.26 91310.00 92628.01     4069.841 41.47686  46.24264
#> 2:    BTC 92624.41 96132.00 91884.18 93390.63     2960.960 43.37358  46.07701
#> 3:    SPY   597.54   597.78   590.76   595.01 64969300.000 47.84216  49.40461
#> 4:    SPY   587.89   591.74   584.41   588.22 56578800.000 41.88246  47.09937
#>            ATR       SMA
#>          <num>     <num>
#> 1: 3921.548335 98404.199
#> 2: 3944.853454 98275.220
#> 3:    6.544245   598.563
#> 4:    6.833944   598.392
```

> **NOTE:** In the functional form each indicator has to be a
> \<vector\>, hence the `[[1]]` on indicators that are passed `.SD`.

### Candlestick patterns

Patterns behave like indicators. All patterns require an OHLC-object, so
they are always passed `.SD`:

``` r

assets_data.table[
  ,
  DojiStar := talib::dojiStar(
    .SD
  )
  ,
  by = symbol
]
```

The resulting column can be used in `i` and `by` like any other column.
Below is an example of counting the signals for each asset:

``` r

assets_data.table[
  DojiStar != 0,
  .N,
  by = .(symbol, DojiStar)
]
#>    symbol DojiStar     N
#>    <char>    <num> <int>
#> 1:    BTC       -1     2
#> 2:    BTC        1     2
#> 3:    SPY        1     4
#> 4:    SPY       -1     8
```

> **Candlestick Patterns** See
> [`vignette("candlestickPatterns", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/candlestickPatterns.md)
> for more details on how to use candlesticks.

### Missing values

The bundled Cosmos (ATOM) has missing values. `na.bridge` is passed the
same way as any other argument:

``` r

atom_data.table <- data.table::as.data.table(
  talib::ATOM,
  keep.rownames = "index"
)

atom_data.table[
  ,
  c("UpperBand", "MiddleBand", "LowerBand") := talib::bollinger_bands(
    .SD,
    na.bridge = TRUE
  )
  ,
]
```

``` r

summary(
  atom_data.table[
    ,
    .(close, UpperBand, MiddleBand, LowerBand)
  ]
)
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
deliberate design choice, and the \<data.table\> itself is not
validated. There are four cases to be aware of:

| Case | Consequence | Solution |
|----|----|----|
| The rows are not sorted by time | The indicator is calculated in the order of the rows, without a warning. | [`data.table::setorder()`](https://rdrr.io/pkg/data.table/man/setorder.html) |
| `by` is missing for multiple assets | The indicator is calculated across assets, without a warning. | `by = symbol` |
| The column names are not lowercase OHLC-V | Error | `formula` |
| The number of names on the left-hand side of `:=` differs from the number of outputs | Error | Call the indicator without `:=` first |

In the first two cases the indicator is calculated without a warning or
an error, and it is the responsibility of the user to sort and group the
\<data.table\>. The third case is best illustrated with an example:

``` r

data.table::setnames(
  asset_data.table,
  old = "close",
  new = "Close"
)

try(
  asset_data.table[
    ,
    talib::ATR(
      .SD
    )
    ,
  ]
)
#> Error in series.data.frame(x = x, formula = formula, formula.default = ~high +  : 
#>   Expected to find columns 'high', 'low', 'close' similar columns found: 'high', 'low', 'Close', 'LowerBand', 'SlowK', 'SlowD'
```

The indicator expects to find `close`, which is now named `Close`. The
correct call is:

``` r

tail(
  asset_data.table[
    ,
    talib::ATR(
      .SD,
      formula = ~ high + low + Close
    )
    ,
  ]
)
#>          ATR
#> 361 4277.273
#> 362 4262.287
#> 363 4069.542
#> 364 3945.878
#> 365 3921.548
#> 366 3944.853
```

> **{tidyverse}** See [Using {talib} with
> {tidyverse}](https://serkor1.github.io/ta-lib-R/articles/withTidyverse.md)
> for the equivalent calls with {dplyr} and {tibble}.
