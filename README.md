
<!-- README.md is generated from dev/README.Rmd. Please edit that file -->

# {talib}: The Technical Analysis Library for R <a href="https://serkor1.github.io/ta-lib-R/"><img src="man/figures/logo.svg" align="right" height="170" alt="talib website" /></a>

<!-- badges: start -->

[![CI/CD](https://github.com/serkor1/ta-lib-R/actions/workflows/ci.yaml/badge.svg)](https://github.com/serkor1/ta-lib-R/actions/workflows/ci.yaml)
[![Remote
Install](https://github.com/serkor1/ta-lib-R/actions/workflows/remote-install.yaml/badge.svg)](https://github.com/serkor1/ta-lib-R/actions/workflows/remote-install.yaml)
[![Codecov test
coverage](https://codecov.io/gh/serkor1/ta-lib-R/graph/badge.svg)](https://app.codecov.io/gh/serkor1/ta-lib-R)
[![CRAN
status](https://www.r-pkg.org/badges/version/talib)](https://CRAN.R-project.org/package=talib)
[![CRAN RStudio mirror
downloads](https://cranlogs.r-pkg.org/badges/last-month/talib?color=blue)](https://r-pkg.org/pkg/talib)
<!-- badges: end -->

The goal of {talib} is to provide bindings for the
[TA-Lib](https://github.com/TA-Lib/ta-lib) library, which has been the
reference implementation of technical analysis since its release in
2001: an open-source `C` library whose indicators and candlestick
pattern recognition routines sit behind trading platforms, research
tools and language bindings across the industry.

## Features

<table>

<tr>
<th width="50%" align="left" valign="middle">Technical Analysis Indicators</th>
<th width="50%" align="left" valign="middle">Candlestick Pattern Recognition</th>
</tr>

<tr>

<td width="50%" valign="top">

Over 140 indicators covering momentum, trend, volatility, volume and
cycle analysis: ADX, MACD, RSI, Stochastic, Bollinger Bands and
[more](https://serkor1.github.io/ta-lib-R/reference/index.html). Each
one is computed by TA-Lib, the C library the industry has used as its
reference since 2001.

</td>

<td width="50%" valign="top">

All TA-Lib [candlestick
patterns](https://serkor1.github.io/ta-lib-R/reference/index.html#candlestick-patterns),
from Doji and Hammer to Engulfing and Morning Star. Each one scans an
OHLC series and flags every bar where the pattern occurs as bullish or
bearish, through the same interface as the indicators.

</td>

</tr>

<tr>
<th colspan="2" align="left" valign="middle">Interactive and Static Financial Charts</th>
</tr>

<tr>

<td colspan="2" valign="top">

Turn any OHLC-V series into a candlestick chart, then layer indicators
and detected patterns on top or in their own panels. The same code
renders an interactive chart with
[{plotly}](https://github.com/plotly/plotly.R) or a publication-ready
one with [{ggplot2}](https://ggplot2.tidyverse.org/). For more details
see the [charting
documentation](https://serkor1.github.io/ta-lib-R/articles/charting.html)

</td>

</tr>

</table>

## Basic usage

Every indicator and candlestick pattern is a single function. It takes
an OHLC-V series and returns an object of the same class, with one
column per output.

``` r
patterns <- talib::doji_star(
  talib::GOOGL
)

tail(patterns)
#>            CDLDOJISTAR
#> 2021-12-22           0
#> 2021-12-23           0
#> 2021-12-27           0
#> 2021-12-28           0
#> 2021-12-29           0
#> 2021-12-30           0
```

Most bars match nothing, so keep only the ones that do:

``` r
tail(
  patterns[
    which(patterns$CDLDOJISTAR != 0),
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

## Installation

<table align="center">

<tr>
<th width="50%" align="left" valign="middle">Stable version</th>
<th width="50%" align="left" valign="middle">Development version</th>
</tr>

<tr>

<td width="50%" valign="top">

The latest stable version can be installed from CRAN:

``` r
install.packages("talib")
```

</td>

<td width="50%" valign="top">

The development version can be installed from GitHub:

``` r
pak::pak("serkor1/ta-lib-R")
```

</td>

</tr>

</table>

## Code of Conduct

Please note that [{talib}](https://serkor1.github.io/ta-lib-R/) is
released with a [Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
