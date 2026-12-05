
<!-- README.md is generated from README.Rmd. Please edit that file -->

# {talib}: Technical Analysis Library <a href="https://serkor1.github.io/ta-lib-R/"><img src="../man/figures/logo.svg" align="right" height="170" alt="talib website" /></a>

<!-- badges: start -->

<!-- badges: end -->

[TA-Lib](https://github.com/TA-Lib/ta-lib) has been the reference
implementation of technical analysis since its release in 2001: an
open-source `C` library whose indicators and candlestick pattern
recognition routines sit behind trading platforms, research tools and
language bindings across the industry.
[{talib}](https://serkor1.github.io/ta-lib-R/) makes that library
available in `R`. Rather than reimplementing its algorithms or passing
through an intermediate layer, it binds the TA-Lib `C` library directly
through `R`’s native `C` API. Every value it returns is therefore
computed by TA-Lib itself, at the speed of compiled `C`, and agrees with
the results obtained wherever else TA-Lib is used.

> \[!NOTE\]
>
> Both [TA-Lib](https://github.com/TA-Lib/ta-lib) and
> [{talib}](https://serkor1.github.io/ta-lib-R/) are under active
> development, and a lot of features have not been ported yet. If
> something you need is missing, please open an
> [issue](https://github.com/serkor1/ta-lib-R/issues).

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

## Installation and cloning

<table align="center">

<tr>

<td width="50%" valign="top">

**Stable version** <br>

``` r
install.packages("talib")
```

</td>

<td width="50%" valign="top">

**Development version** <br>

``` r
pak::pak("serkor1/ta-lib-R")
```

</td>

</tr>

<td colspan="2" valign="top">

**Source** <br>

``` bash
git clone --recurse-submodules https://github.com/serkor1/ta-lib-R.git
cd ta-lib-R
```

</td>

</tr>

</table>

## Code of Conduct

Please note that [{talib}](https://serkor1.github.io/ta-lib-R/) is
released with a [Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
