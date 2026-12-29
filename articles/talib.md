# {talib}: The Technical Analysis Library for R

The goal of [{talib}](https://github.com/serkor1/ta-lib-R/) is to
provide bindings for the [TA-Lib](https://github.com/TA-Lib/ta-lib)
library, which has been the reference implementation of technical
analysis since its release in 2001: an open-source C library whose
indicators and candlestick pattern recognition routines sit behind
trading platforms, research tools and language bindings across the
industry.

## Overview

Each function, indicator hereafter, are built as S3-function and has the
same signature:

``` r

foo(
    x,          ## (required): OHLC-V
    formula,    ## (optional): Column selectors
    fooBar,     ## (optional): Additional parameters
    na.bridge,  ## (optional): <NA>-control
    ...         ## (optional): Additional arguments passed to model.frame
)
```

The argument `x` is treated as an object that is coercible to
`<data.frame>` unless it the indicator takes a univariate series in
which case `x` is taken as-is. `formula` is a `<formula>` primarily used
for column names that are different from OHLC-V (Open, High, Low, Close
and Volume); by default it will look for lowercase names. All arguments
between `formula` and `na.bridge` indicator-specific and will always be
camelCase-named. `na.bridge` is a `<logical>` control-flag for handling
\<NA\>-values.

Below is a simple demonstration of the volatility normalized
MACD-indicator:

``` r

tail(
    talib::MACDV(
        talib::SPY,
        fastPeriod   = 12L,
        slowPeriod   = 26L,
        signalPeriod = 9L,
        na.bridge    = TRUE
    )
)
#>          MACD MACDSignal  MACDHist
#> 496 13.195686   67.79246 -54.59678
#> 497  8.045962   55.84316 -47.79720
#> 498 12.825314   47.23959 -34.41428
#> 499 16.674947   41.12666 -24.45172
#> 500 10.557671   35.01286 -24.45519
#> 501 -2.766210   27.45705 -30.22326
```

Notice that `formula` are not passed, as it is an optional argument; the
underlying logic assumes that its missing by default. This is true for
all indicators. All indicators comes with three different aliases as
shown in the table below for the Bollinger Bands:

[TABLE]

The first *TA-Lib* follows the Python and TA-Lib convention while
*camelCase* and *snake_case* follows oldschool R finance packages and
tidyverse-style, respectively.

[{talib}](https://github.com/serkor1/ta-lib-R/) is built on top of
[TA-Lib](https://github.com/TA-Lib/ta-lib) with the philosophy of *you
pay for what you order* which means that derived indicators are not
included. This is best illustrated as follows:

[TABLE]

The Bollinger Bands %B are derived from the Bollinger Bands

``` math
\frac{price - LowerBand}{UpperBand - LowerBand}
```

Which is a rather cheap calculation; but its excluded from the
[`bollingerBands()`](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md)-call
nonetheless.

## Basic usage

In this section we will use the bundled Bitcoin (BTC) which is a
`<data.frame>` with dates as rownames (See below). We will cover
indicators that requires univariate or multivariate price series, and
candlestick patterns.

``` r

head(
    talib::BTC
)
#>                         open     high      low    close    volume
#> 2024-01-01 01:00:00 42274.27 44199.99 42181.24 44185.08  831.2529
#> 2024-01-02 01:00:00 44185.10 45917.99 44152.17 44966.40 2075.5781
#> 2024-01-03 01:00:00 44966.40 45521.46 40555.00 42863.17 2224.9366
#> 2024-01-04 01:00:00 42863.16 44798.85 42651.13 44190.77 1790.5560
#> 2024-01-05 01:00:00 44190.77 44392.00 42362.50 44179.33 2482.6105
#> 2024-01-06 01:00:00 44179.34 44250.79 43443.91 43994.18  705.4133
```

### Univariate input: Simple Moving Average (SMA)

The SMA takes a univariate price series; this can be passed as a
\<data.frame\> or a \<vector\>. While either approach produces the same
result, the output class differs.

[TABLE]

Which, also, highlights an important aspect of
[{talib}](https://github.com/serkor1/ta-lib-R/): class in, class out.
However, an indicator will *only* respect this *if* the output is a
univariate output too. To illustrate this, consider the case of the
Moving Average Convergence Divergence (MACD) indicator which produces
multivariate output:

``` r

talib::MACD(
   talib::BTC$close
)
#>           MACD MACDSignal   MACDHist
#>   1         NA         NA         NA
#>   2         NA         NA         NA
#>   3         NA         NA         NA
#>   4         NA         NA         NA
#>   5         NA         NA         NA
#>   6         NA         NA         NA
#>   7         NA         NA         NA
#>   8         NA         NA         NA
#>   9         NA         NA         NA
#>  10         NA         NA         NA
#> ...                                 
#> 357 1435.84250  2700.1432 -1264.3007
#> 358  978.55065  2355.8247 -1377.2741
#> 359  913.41977  2067.3437 -1153.9240
#> 360  912.91666  1836.4583  -923.5416
#> 361  608.68287  1590.9032  -982.2204
#> 362  243.07106  1321.3368 -1078.2657
#> 363   29.87501  1063.0444 -1033.1694
#> 364 -261.68536   798.0985 -1059.7838
#> 365 -561.79956   526.1189 -1087.9184
#> 366 -729.69370   274.9564 -1004.6501
```

In this case it produces a \<list\>-object which is the default class
for all indicators. If the rownames carries importance, it is best
passed as a \<data.frame\>:

``` r

tail(
   talib::MACD(
       talib::BTC,
       formula = ~open
   )
)
#>                           MACD MACDSignal   MACDHist
#> 2024-12-26 01:00:00  913.17748  1836.7657  -923.5882
#> 2024-12-27 01:00:00  608.79743  1591.1720  -982.3746
#> 2024-12-28 01:00:00  243.07132  1321.5519 -1078.4806
#> 2024-12-29 01:00:00   30.04419  1063.2503 -1033.2062
#> 2024-12-30 01:00:00 -261.64504   798.2713 -1059.9163
#> 2024-12-31 01:00:00 -562.14783   526.1874 -1088.3353
```

This preserves the \<data.frame\>-class and the rownames.

### Multivariate input

Of indicators that takes multivariate input series the Fast Stochastic
and any candlestick patterns comes to mind (see below). It works the
same way as with univariate series except that it does not accept
\<vector\>-class input.

[TABLE]

The key take-away is that indicators are called the same way and are
uniform across multivariate/univariate input and output.

> **Candlestick Patterns** See
> [`vignette("candlestickPatterns", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/candlestickPatterns.md)
> for more details on how to use candlesticks.

## Disclaimer

The `formula` argument takes a \<formula\> of column names present in
the input series. And *everything* are passed down to the C-routines in
the same order as the \<formula\>; this is a deliberate design choice
and it comes with *all* sorts of risks. The most important risk is that
there is no checks whatsoever. Consider the Acceleration Bands as an
example, its calculated as follows:

``` math
UpperBand = SMA \left(High \left(1 + 4 \frac{High - Low}{High + Low} \right)\right)
```

``` math
LowerBand = SMA \left(Low \left(1 - 4 \frac{High - Low}{High + Low} \right)\right)
```

Below is an illustration:

[TABLE]

By default
[`accelerationBands()`](https://serkor1.github.io/ta-lib-R/reference/acceleration_bands.md)
uses the correct columns and order (top cell); which can also be passed
explicitly (bottom left cell) - this produces the same result
bit-for-bit. However, there is no harness against “misspecifying” the
formula and will produces non-canonical results (bottom right cell).
