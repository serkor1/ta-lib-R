# Candlestick Pattern Recognition

[{talib}](https://github.com/serkor1/ta-lib-R/) provides bindings for
the [TA-Lib](https://github.com/TA-Lib/ta-lib) library, and one subset
of the available Technical Analysis indicators are Japanese Candlestick
Patterns. These patterns are identified using data- and parameter driven
approaches which provides a high degree of flexbility but at the cost of
higher responsibility.

This vignette covers the most important aspects of candlestick pattern
recognition and how various sensitiivity parameters can be set
correctly.

## Overview

Each function, pattern hereafter, are built as S3 functions and has the
same signature:

``` r

foo(
    x,          ## (required): OHLC-V
    formula,        ## (optional): Column selectors
    penetration,## (optional): Additional pattern-specific parameter
    na.bridge,  ## (optional): <NA>-control
    ...         ## (optional): Additional arguments passed to model.frame
)
```

The `penetration`-argument is *only* relevant for some patterns.
Patterns behaves like indicators (See
[`vignette("talib", package = "talib")`](https://serkor1.github.io/ta-lib-R/articles/talib.md)
for a detailed walkthrough) with the only exception that there are no
other optional arguments than `penetration` and all patterns requires an
OHLC-object. Full stop.

Below is a simple demonstration of the Doji Star pattern:

``` r

tail(
    talib::dojiStar(
        talib::BTC
    )
)
#>                     DojiStar
#> 2024-12-26 01:00:00        0
#> 2024-12-27 01:00:00        0
#> 2024-12-28 01:00:00        0
#> 2024-12-29 01:00:00        0
#> 2024-12-30 01:00:00        0
#> 2024-12-31 01:00:00        0
```

All patterns comes with three different aliases as shown in the table
below for the Doji Star:

[TABLE]

A pattern returns a zero, positive or negative value. Positive values
are bullish signals, negative values are bearish signals, and zero means
no signal. This sign convention holds for *all* patterns, although some
patterns only signal in one direction.

> **NOTE:** Some patterns are inherent bullish or bearish. This means
> that negative and/or positive signals is not necessarily a fixed
> co-occurrence.

At the time of writing [{talib}](https://github.com/serkor1/ta-lib-R)
has no high-level functions for patterns - this is still a work in
progress. This means that counting and summarizing patterns are done
with `R`’s built-in functions. Below is an example of counting signals:

``` r

table(
    talib::dojiStar(
        talib::BTC
    )
)
#> DojiStar
#>  -1   0   1 
#>   2 351   2
```

The output in this case indicates that two bearish and two bullish
signals were identified for BTC. Below is an example routine on
identifying the first bearish signal:

``` r

## store pattern
patterns <- talib::dojiStar(
    talib::BTC
)

talib::BTC[
    min(which(patterns$DojiStar == -1)),
]
#>                      open     high      low    close   volume
#> 2024-02-15 01:00:00 51842 52843.76 51363.35 51930.26 1028.246
```

Whether you should decide to short, panic-sell or buy is out of the
scope of this vignette.

### Available options

All patterns are subject to parameter sensitivity (alpha) and the number
of included number of candles (N), see the table below:

| Group | Option | N | alpha | Rule |
|:---|----|---:|---:|----|
| Body | `talib.BodyLong` | 10 | 1.0 | body \> average body |
|  | `talib.BodyVeryLong` | 10 | 3.0 | body \> 3× average body |
|  | `talib.BodyShort` | 10 | 1.0 | body \< average body |
|  | `talib.BodyDoji` | 10 | 0.1 | body \< 10% of average high–low range |
| Shadow | `talib.ShadowLong` | 0 | 1.0 | shadow \> real body |
|  | `talib.ShadowVeryLong` | 0 | 2.0 | shadow \> 2× real body |
|  | `talib.ShadowShort` | 10 | 1.0 | shadow \< half the average shadow sum |
|  | `talib.ShadowVeryShort` | 10 | 0.1 | shadow \< 10% of average high–low range |
| Distance | `talib.Near` | 5 | 0.2 | distance ≤ 20% of average high–low range |
|  | `talib.Far` | 5 | 0.6 | distance ≥ 60% of average high–low range |
|  | `talib.Equal` | 5 | 0.05 | distance ≤ 5% of average high–low range |
| **NOTE:** Averages are taken over the N previous candles. |  |  |  |  |

These parameters can be set using
[`options()`](https://rdrr.io/r/base/options.html), which persists
across calls and are reset between sessions.

[TABLE]

**Warning:** These options changes the sensitivity of the pattern
recognition, please understand the consequences of this, before you
proceed.

### Normalizing output

By default the returned values are \<double\>:

``` r

table(
    talib::engulfing(
        talib::BTC
    )
)
#> Engulfing
#>   -1 -0.8    0  0.8    1 
#>   19   11  297   12   25
```

But upstream returns \<integer\> values:

``` r

options(talib.normalize = FALSE)

table(
    talib::engulfing(
        talib::BTC
    )
)
#> Engulfing
#> -100  -80    0   80  100 
#>   19   11  297   12   25
```

The underlying interpretation are the same; just different types. Values
below 1.0 or 100 indicators signal confidence.

## Advanced usage

To the best of my knowledge there are no “simple” approach to pattern
recognition in Technical Analysis (TA); Identifying a Doji, for example,
especially when scanning multiple charts are more in the eyes of the
beholder than a fixed rule. Nonetheless, this process of identifying
patterns in general has a data- and rule-driven algorithmic approach,
which can be fine-tuned.

### Doji-patterns

> A doji is a single candlestick pattern in which the open and close
> prices of the security or market are the same or very close to it.
>
> **Source:** [Investopedia](https://en.wikipedia.org/wiki/Doji)

Using the Doji-pattern as is below:

``` r

table(
    talib::doji(
        talib::BTC
    )
)
#> Doji
#>   0 100 
#> 300  56
```

Yields 56 identified patterns. The decision rule of classifying a candle
as a Doji can be changed using `option()`. Below we change the
sensitivity of the identification:

``` r

sapply(
    X = c(0.01, 0.1, 0.15, 0.2),
    function(alpha) {

        options(talib.BodyDoji.alpha = alpha)

        sum(
            talib::doji(talib::BTC)$Doji != 0,
            na.rm = TRUE
        )
    
    }
)
#> [1]   5  56  85 109
```

Under the hood the a Doji is identified *if* the real body of the candle
is shorter than 10% of the average of the 10 previous candles’ high-low
range by default. Increasing this parameter relaxes this restriction,
and thereby identifies more Dojis.

The number of previous candles can also be adjusted via `option()` as
follows:

``` r

sapply(
    X = c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10),
    function(lookback) {

        options(talib.BodyDoji.N = lookback)

        sum(
            talib::doji(talib::BTC)$Doji != 0,
            na.rm = TRUE
        )
    
    }
)
#>  [1] 59 59 61 60 62 56 57 57 57 56
```

Before running this, the BodyDoji sensitivity is reset by running
`options(talib.BodyDoji.alpha = NULL)`. Here I changed the number
candles that Doji is being tested against; notice that there are obvious
correlation between the lookback and identified patterns.

### Three white soldiers

The definition of Three White Soldiers is given below:

> Three White Soldiers is a bullish candlestick pattern consisting of
> three consecutive long-bodied rising candles that may signal a
> reversal of a downtrend.
>
> **Source:**
> [Investopedia](https://en.wikipedia.org/wiki/Three_white_soldiers)

Using the pattern as-is below:

``` r

table(
    talib::threeWhiteSoldiers(
        talib::BTC
    )
)
#> ThreeWhiteSoldiers
#>   0 
#> 354
```

This yields no identified patterns. However, after studying the charts,
changing the sensitivity of the parameters *should* yield a few
identifications. Before we do that, let us revisit the definition: *a
pattern consists of three long candlesticks that trend upward like a
staircase*; “Long candlesticks” or “long-bodied candlesticks” are, among
other things, a candle that closes near its high, i.e. one with a *very
short* upper shadow; this implies that we can relax the definition of a
very short shadow:

``` r

sapply(
    X = c(0.15, 0.2, 0.3, 0.4),
    function(alpha) {

        options(talib.ShadowVeryShort.alpha = alpha)

        sum(
            talib::threeWhiteSoldiers(talib::BTC)$ThreeWhiteSoldiers != 0,
            na.rm = TRUE
        )
    
    }
)
#> [1]  0  1  7 12
```

Similar to the Doji pattern above, this changes the definition of a very
short shadow to shorter than 20% of the average of the 10 previous
candle’s high-low range, instead of the default value of 10%.
