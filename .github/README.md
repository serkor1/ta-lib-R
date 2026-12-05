
<!-- README.md is generated from README.Rmd. Please edit that file -->

# {talib}: Technical Analysis Library <a href="https://serkor1.github.io/ta-lib-R/"><img src="../man/figures/logo.svg" align="right" height="170" alt="talib website" /></a>

<!-- badges: start -->

<!-- badges: end -->

[{talib}](https://serkor1.github.io/ta-lib-R/) is an `R`-native
[TA-Lib](https://github.com/TA-Lib/ta-lib)-wrapper which provides a
stable interface to standard technical analysis algorithms used across
the industry since 2001.

## Features

<table>

<tr>

<td width="50%" valign="top">

**Technical Analysis Indicators** <br> Over 140 indicators covering
momentum, trend, volatility, volume and cycle analysis: ADX, MACD, RSI,
Stochastic, Bollinger Bands and
[more](https://serkor1.github.io/ta-lib-R/reference/index.html). Each
one is computed by TA-Lib, the C library the industry has used as its
reference since 2001.

</td>

<td width="50%" valign="top">

**Candlestick Pattern Recognition** <br> All TA-Lib [candlestick
patterns](https://serkor1.github.io/ta-lib-R/reference/index.html#candlestick-patterns),
from Doji and Hammer to Engulfing and Morning Star. Each one scans an
OHLC series and flags every bar where the pattern occurs as bullish or
bearish, through the same interface as the indicators.

</td>

</tr>

<tr>

<td colspan="2" valign="top">

**Interactive and Static Financial Charts**<br> Turn any OHLC-V series
into a candlestick chart, then layer indicators and detected patterns on
top or in their own panels. The same code renders an interactive chart
with [{plotly}](https://github.com/plotly/plotly.R) or a
publication-ready one with [{ggplot2}](https://ggplot2.tidyverse.org/).
For more details see the [charting
documentation](https://serkor1.github.io/ta-lib-R/articles/charting.html)

</td>

</tr>

</table>

## Installation

### Latest version

``` r
install.packages("talib")
```

### Development version

``` r
pak::pak("serkor1/ta-lib-R")
```

## Basic usage

All functions

### Technical indicators

``` r
tail(
  talib::accelerationBands(
    talib::GOOGL
  )
)
#>            UpperBand MiddleBand LowerBand
#> 2021-12-22  152.2808   144.4920  136.5181
#> 2021-12-23  152.3718   144.5318  136.6305
#> 2021-12-27  152.4050   144.8180  137.0488
#> 2021-12-28  152.4889   144.8758  137.1725
#> 2021-12-29  152.2911   145.1137  137.6320
#> 2021-12-30  151.9771   145.3711  138.2512
```

### Candlestick patterns

``` r
## identified patterns
tail(
  patterns <- talib::dojiStar(
    talib::GOOGL
  )
)
#>            CDLDOJISTAR
#> 2021-12-22           0
#> 2021-12-23           0
#> 2021-12-27           0
#> 2021-12-28           0
#> 2021-12-29           0
#> 2021-12-30           0
```

``` r
tail(
  patterns[
    which(patterns$CDLDOJISTAR %in% c(-1, 1))
  ]
)
#>            CDLDOJISTAR
#> 2021-03-25           1
#> 2021-08-30          -1
#> 2021-10-15          -1
#> 2021-10-19          -1
#> 2021-10-25           1
#> 2021-12-14           1
```

> \[!IMPORTANT\]
>
> Installation requires CMake

## Code of Conduct

Please note that [{talib}](https://serkor1.github.io/ta-lib-R/) is
released with a [Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
