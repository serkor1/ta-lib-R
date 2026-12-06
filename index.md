# {talib}: The Technical Analysis Library for R

The goal of {talib} is to provide bindings for the
[TA-Lib](https://github.com/TA-Lib/ta-lib) library, which has been the
reference implementation of technical analysis since its release in
2001: an open-source `C` library whose indicators and candlestick
pattern recognition routines sit behind trading platforms, research
tools and language bindings across the industry.

## Features

| Technical Analysis Indicators | Candlestick Pattern Recognition |
|----|----|
| Over 140 indicators covering momentum, trend, volatility, volume and cycle analysis: ADX, MACD, RSI, Stochastic, Bollinger Bands and [more](https://serkor1.github.io/ta-lib-R/reference/index.html). Each one is computed by TA-Lib, the C library the industry has used as its reference since 2001. | All TA-Lib [candlestick patterns](https://serkor1.github.io/ta-lib-R/reference/index.html#candlestick-patterns), from Doji and Hammer to Engulfing and Morning Star. Each one scans an OHLC series and flags every bar where the pattern occurs as bullish or bearish, through the same interface as the indicators. |
| Interactive and Static Financial Charts |  |
| Turn any OHLC-V series into a candlestick chart, then layer indicators and detected patterns on top or in their own panels. The same code renders an interactive chart with [{plotly}](https://github.com/plotly/plotly.R) or a publication-ready one with [{ggplot2}](https://ggplot2.tidyverse.org/). For more details see the [charting documentation](https://serkor1.github.io/ta-lib-R/articles/charting.html) |  |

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

[TABLE]

## Code of Conduct

Please note that [{talib}](https://serkor1.github.io/ta-lib-R/) is
released with a [Contributor Code of
Conduct](https://contributor-covenant.org/version/2/1/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.
