# Financial Charts

[{talib}](https://github.com/serkor1/ta-lib-R/) ships with a charting
system built on two backends;
[{plotly}](https://github.com/plotly/plotly.R) (interactive, default)
and [{ggplot2}](https://github.com/tidyverse/ggplot2) (static). This
vignette covers how charts are built, combined and styled.

## Overview

A chart is built in two steps;
[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md)
creates the price chart, and
[`indicator()`](https://serkor1.github.io/ta-lib-R/reference/indicator.md)
adds indicators to it:

``` r

chart(
    x,      ## (required): OHLC-V
    type,   ## (optional): "candlestick" or "ohlc"
    idx,    ## (optional): Labels for the x-axis
    title,  ## (optional): Chart title
    ...     ## (optional): Additional arguments passed to the backend
)

indicator(
    FUN,    ## (required): Indicator
    ...     ## (optional): Additional arguments passed to the indicator
)
```

The argument `x` is treated as an object that is coercible to
\<data.frame\>, and `FUN` is any indicator with a charting method (See
[`vignette("talib", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/talib.md)
for a detailed walkthrough).

Below is a simple demonstration of a candlestick chart with two Simple
Moving Averages (SMA) and the Relative Strength Index (RSI):

``` r

{
    talib::chart(talib::BTC)
    talib::indicator(talib::SMA, timePeriod = 7)
    talib::indicator(talib::SMA, timePeriod = 14)
    talib::indicator(talib::RSI)
}
```

Notice that the data is passed once; all indicators are calculated on
the data from the latest
[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md)-call.
The curly braces only prevent the intermediate charts from being
printed. Indicators that share the scale of the price are drawn on the
main chart, the remaining indicators are drawn in subcharts below it.
This is true for all indicators.

> **NOTE:**
> [`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md) and
> its
> [`indicator()`](https://serkor1.github.io/ta-lib-R/reference/indicator.md)-calls
> must be made in the same function body, or at the top-level of the
> same session.

## Basic usage

In this section we will use the bundled Bitcoin (BTC) which is a
\<data.frame\> with dates as rownames.

### Chart types

[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md) draws
candlesticks by default. Below is the same series as OHLC-bars, with a
custom title:

``` r

talib::chart(
    x     = talib::BTC,
    type  = "ohlc",
    title = "Bitcoin (USDC)"
)
```

If `title` is not passed, the name of the object passed to `x` is used.

### Combining indicators

By default each indicator with its own scale gets its own subchart. An
indicator can be passed to
[`indicator()`](https://serkor1.github.io/ta-lib-R/reference/indicator.md)
in two different ways as shown in the table below:

[TABLE]

A function adds a single indicator. Calls are combined in the *same*
subchart, and each call keeps its own arguments:

``` r

{
    talib::chart(talib::BTC)
    talib::indicator(talib::BBANDS)
    talib::indicator(
        talib::RSI(timePeriod = 10),
        talib::RSI(timePeriod = 14),
        talib::RSI(timePeriod = 21)
    )
    talib::indicator(talib::MACD)
}
```

The combined indicators do not have to be of the same type; whether it
makes sense to combine them is on the one building the chart.

### Standalone indicators

An indicator can be charted without a price chart. In this case the data
is passed via `data`:

``` r

{
    ## clear existing charts
    talib::chart()

    talib::indicator(
        talib::MACD,
        data = talib::BTC
    )
}
```

Calling
[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md)
without arguments clears the existing chart; without it the indicator is
added to the latest
[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md)-call.

> **NOTE:** Indicators passed as calls can not be charted standalone.

### Labels and subsets

By default the x-axis is the rownames of the data, unless these are
integer-like in which case it is the row index. The labels can be
replaced by passing a \<vector\> to `idx`. Indicators can be restricted
to parts of the chart by passing a \<logical\> vector to `subset`:

``` r

{
    talib::chart(talib::BTC)

    talib::indicator(
        talib::BBANDS,
        subset = 1:nrow(talib::BTC) %in% 50:100
    )

    talib::indicator(
        talib::ACCBANDS,
        subset = 1:nrow(talib::BTC) %in% 101:151
    )
}
```

The data itself is not subsetted; only the indicator.

## Themes

The colors of a chart are controlled by themes. A theme can be set, and
customized, using
[`set_theme()`](https://serkor1.github.io/ta-lib-R/reference/set_theme.md):

[TABLE]

A theme persists across charts until it is changed, and is reset between
sessions. The available themes are listed in the table below:

| Theme | Background | Candles (bullish / bearish) |
|----|----|----|
| `default` | dark | cyan / blue |
| `hawks_and_doves` | light | shades of gray |
| `payout` | dark | teal / dark slate |
| `tp_slapped` | light | teal / red |
| `trust_the_process` | light | shades of gray |
| `bloomberg_terminal` | dark | orange / gray |
| `limit_up` | dark | light gray / dark gray |
| `bid_n_ask` | light | blue / red |
| **NOTE:** All themes but `tp_slapped` are colorblind-friendly, see [`?chart_themes`](https://serkor1.github.io/ta-lib-R/reference/chart_themes.md) for more details. |  |  |

Below is the Payout theme with customized candles:

``` r

{
    talib::set_theme(
        "payout",
        bullish_body = "#00FF00",
        bearish_body = "#FF0000"
    )

    talib::chart(talib::BTC)
    talib::indicator(talib::SMA, timePeriod = 14)
    talib::indicator(talib::MACD)
}
```

Each theme consists of the candle colors (`bullish_body`,
`bullish_wick`, `bullish_border`, `bearish_body`, `bearish_wick` and
`bearish_border`), the general colors (`background_color`,
`foreground_color`, `text_color`, `gridcolor` and `threshold_color`) and
`colorway`; a \<vector\> of 10 colors used for the indicators. All of
them can be customized.

## Available options

The layout of a chart is controlled by the options in the table below:

| Option | Default | Description |
|----|----|----|
| `talib.chart.backend` | `“plotly”` | `“plotly”` or `“ggplot2”` |
| `talib.chart.main` | `0.7` | height of the main chart as a fraction of the total height |
| `talib.chart.scale` | `1` | scaling factor of all font sizes |
| `talib.chart.legend` | `TRUE` | show legends |
| `talib.chart.slider` | `FALSE` | add a range slider below the x-axis |
| `talib.chart.slider.size` | `0.05` | height of the range slider as a fraction of the total height |
| `talib.chart.modebar` | `NULL` | show the modebar; `NULL` shows it on hover |
| **NOTE:** The slider and modebar are only available for `“plotly”`. |  |  |

These options can be set using
[`options()`](https://rdrr.io/r/base/options.html), which persists
across calls and are reset between sessions.

[TABLE]

### Static charts

Static charts are built with
[{ggplot2}](https://github.com/tidyverse/ggplot2) by changing the
backend:

``` r

{
    options(talib.chart.backend = "ggplot2")
    talib::set_theme$hawks_and_doves

    talib::chart(talib::BTC)
    talib::indicator(talib::SMA, timePeriod = 14)
    talib::indicator(talib::RSI)
}
```

![](chartingIndicators_files/figure-html/unnamed-chunk-16-1.png)

[`chart()`](https://serkor1.github.io/ta-lib-R/reference/chart.md) and
[`indicator()`](https://serkor1.github.io/ta-lib-R/reference/indicator.md)
are called the same way regardless of the backend. Full stop.
