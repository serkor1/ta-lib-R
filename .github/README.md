
<!-- README.md is generated from README.Rmd. Please edit that file -->

# {talib}: The Technical Analysis Library for R <a href="https://serkor1.github.io/ta-lib-R/"><img src="../man/figures/logo.svg" align="right" height="170" alt="talib website" /></a>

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

## :information_source: Features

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

</table>

## :information_source: Basic usage

Every indicator and candlestick pattern is a single function. It takes
an OHLC-V series and returns an object of the same class, with one
column per output. Columns are matched by name; pass a formula such as
`formula = ~high + low + close` to select them yourself.

Each function is exported under three names, so `acceleration_bands()`,
`accelerationBands()` and TA-Lib’s own `ACCBANDS()` are the same
function.

### :arrow_right: Technical indicators

Acceleration Bands for the bundled `GOOGL` series, using the default
20-period window:

``` r
tail(
  talib::acceleration_bands(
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

### :arrow_right: Candlestick patterns

Pattern functions return one value per bar: `1` for a bullish
occurrence, `-1` for a bearish one and `0` when the pattern is absent.

``` r
summary(
    patterns <- talib::doji_star(
        talib::NVDA
    )
)
#> Pattern:  DojiStar 
#> Identified:   11
#>   - First:    12
#>   - Last:     14
```

Most bars match nothing, so keep only the ones that do:

<table style="width: 100%; table-layout: fixed;">

<tr>
<th width="50%" align="left" valign="middle">First two patterns</th>
<th width="50%" align="left" valign="middle">Last two patterns</th>
</tr>

<tr>

<td width="50%" valign="top">

The latest stable version can be installed from CRAN:

``` r
patterns[
    talib::first(DojiStar, n = 2L)
]
#>    DojiStar
#> 14        1
#> 87        1
```

</td>

<td width="50%" valign="top">

The development version can be installed from GitHub:

``` r
patterns[
    talib::last(DojiStar, n = 2L)
]
#>     DojiStar
#> 417       -1
#> 425        1
```

</td>

<tr>

<td colspan="2" valign="top">

``` r
talib::NVDA[
    c(
        talib::first(patterns, n = 2L),
        talib::last(patterns, n = 2L)
    ),
]
#>        open   high    low  close    volume
#> [1,] 23.507 24.823 23.263 23.374 718958000
#> [2,] 18.736 19.512 17.990 18.675 633297000
#> [3,] 49.044 49.927 48.425 49.264 735206000
#> [4,] 44.738 45.673 44.531 44.870 349256000
```

</td>

</tr>

</table>

## :information_source: Installation and cloning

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

<tr>
<th colspan="2" align="left" valign="middle">Source</th>
</tr>

<tr>

<td colspan="2" valign="top">

To contribute, clone the repository with `--recurse-submodules`, since
TA-Lib is vendored as a Git submodule:

``` bash
git clone --recurse-submodules https://github.com/serkor1/ta-lib-R.git
cd ta-lib-R
```

See [Contributing guidelines](CONTRIBUTING.md) for more details.

</td>

</tr>

</table>

> \[!NOTE\]
>
> Installing from source requires [CMake](https://cmake.org/), plus
> [Rtools](https://cran.r-project.org/bin/windows/Rtools/) on Windows or
> the Xcode Command Line Tools on macOS.

## :information_source: Code of Conduct

Please note that [{talib}](https://serkor1.github.io/ta-lib-R/) is
released with a [Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
