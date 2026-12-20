# Handling of missing values

This vignette assumes you understand how `R` handles missing values, and
considers two types of missing values; mechanically missing values, and
missing values. Both can be used interchangeably, so here is a clear
definition on what it means in this package.

| Mechanic \<NA\> | \<NA\> |
|----|----|
| A \<NA\> is mechanically occurring in, for example, the first N - 1 elements of a SMA(N) series. | A \<NA\> is in cases where the data are missing for a regular trading day. |

Each case are handled differently, and deserves a vignette on its own.
This vignette describes the core logic \<NA\>-handling in both cases.

## Mechanically missing values

In this section I consider two cases; leading \<NA\>-values in vectors,
and leading \<NA\>-values in objects coercible to \<data.frame\>.

### Vectors: the trivial case

Consider the following SMA(10) series with its leading `timePeriod - 1`
values being mechanically \<NA\>:

``` r

summary(
  x <- talib::SMA(
    talib::BTC,
    timePeriod = 10L
  )
)
#>       SMA        
#>  Min.   : 40945  
#>  1st Qu.: 59429  
#>  Median : 64259  
#>  Mean   : 65879  
#>  3rd Qu.: 68764  
#>  Max.   :101606  
#>  NAs    :9
```

If we decide to smooth the resulting series again, we can pass it
directly into the function:

``` r

summary(
  x <- talib::EMA(
    x$SMA,
    timePeriod = 10L
  )
)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max.     NAs 
#>   41579   59933   64049   65750   68209  100567      18
```

By default, mechanic \<NA\>-values, are disregarded. This is mainly to
support chaining indicators, as above.

### Other types: the non-trivial case

Let us consider a \<data.frame\> that has mechanically missing values.

``` r

summary(
  x <- do.call(
    cbind,
    lapply(
      c(14L, 21L, 28L), 
      function(timePeriod) {
        x <- talib::RSI(
          x = talib::BTC,
          timePeriod = timePeriod
        )

        names(x) <- paste0(
          "RSI", timePeriod
        )

        x
      })
  )
)
#>      RSI14           RSI21           RSI28      
#>  Min.   :25.73   Min.   :33.05   Min.   :36.64  
#>  1st Qu.:45.51   1st Qu.:47.48   1st Qu.:48.46  
#>  Median :54.61   Median :54.48   Median :54.10  
#>  Mean   :55.29   Mean   :55.28   Mean   :55.22  
#>  3rd Qu.:63.88   3rd Qu.:61.37   3rd Qu.:60.43  
#>  Max.   :87.03   Max.   :82.01   Max.   :78.10  
#>  NAs    :14      NAs    :21      NAs    :28
```

The columns have 14, 21 and 28 leading \<NA\>-values, respectively.
Passing these columns to an indicator works the same way as in the
trivial case:

``` r

summary(
  talib::accelerationBands(
    x = x,
    formula = ~RSI14 + RSI21 + RSI28
  )
)
#>    UpperBand       MiddleBand      LowerBand    
#>  Min.   :27.05   Min.   :41.46   Min.   :43.88  
#>  1st Qu.:45.86   1st Qu.:48.79   1st Qu.:49.23  
#>  Median :56.31   Median :53.48   Median :53.06  
#>  Mean   :56.75   Mean   :55.38   Mean   :55.39  
#>  3rd Qu.:65.30   3rd Qu.:61.19   3rd Qu.:61.64  
#>  Max.   :88.84   Max.   :71.73   Max.   :70.93  
#>  NAs    :47      NAs    :47      NAs    :47
```

This produces an indicator with 47 leading \<NA\>-values; the 28 leading
\<NA\>-values of the input and the 19 from the lookback of the indicator
itself. Under the hood all indicators will count the leading
\<NA\>-values in each column, and enforce the highest count on all
columns.

## Missing values

In this section I consider one case; randomly missing values in
\<data.frame\>. These results extend to \<vector\> as well.

``` r

summary(
  talib::ATOM
)
#>       open            high            low             close      
#>  Min.   : 6.29   Min.   : 6.49   Min.   : 5.560   Min.   : 6.08  
#>  1st Qu.:10.55   1st Qu.:11.07   1st Qu.: 9.973   1st Qu.:10.50  
#>  Median :14.94   Median :16.06   Median :13.775   Median :14.70  
#>  Mean   :19.13   Mean   :20.16   Mean   :18.177   Mean   :19.11  
#>  3rd Qu.:28.03   3rd Qu.:29.25   3rd Qu.:27.190   3rd Qu.:28.14  
#>  Max.   :43.45   Max.   :44.55   Max.   :39.160   Max.   :43.65  
#>  NAs    :27      NAs    :27      NAs    :27       NAs    :27     
#>      volume      
#>  Min.   :  7140  
#>  1st Qu.: 19319  
#>  Median : 32587  
#>  Mean   : 45193  
#>  3rd Qu.: 58951  
#>  Max.   :268166  
#>  NAs    :27
```

### Garbage values

``` r

summary(
  talib::bollingerBands(
    talib::ATOM
  )
)
#>    UpperBand     MiddleBand    LowerBand  
#>  Min.   : NA   Min.   : NA   Min.   : NA  
#>  1st Qu.: NA   1st Qu.: NA   1st Qu.: NA  
#>  Median : NA   Median : NA   Median : NA  
#>  Mean   :NaN   Mean   :NaN   Mean   :NaN  
#>  3rd Qu.: NA   3rd Qu.: NA   3rd Qu.: NA  
#>  Max.   : NA   Max.   : NA   Max.   : NA  
#>  NAs    :272   NAs    :272   NAs    :272
```

This produces an indicator with \<NA\>-values, or just garbage values of
what happens to be in that specific memory-slot at runtime. No warning,
no stoppage. Full stop.

### Accounting for missing values

``` r

summary(
  talib::bollingerBands(
  talib::ATOM,
  na.bridge = TRUE
)
)
#>    UpperBand        MiddleBand       LowerBand     
#>  Min.   : 8.892   Min.   : 7.417   Min.   : 5.471  
#>  1st Qu.:11.896   1st Qu.:10.334   1st Qu.: 8.133  
#>  Median :17.225   Median :14.138   Median :10.205  
#>  Mean   :21.938   Mean   :18.489   Mean   :15.040  
#>  3rd Qu.:32.051   3rd Qu.:28.319   3rd Qu.:23.771  
#>  Max.   :44.518   Max.   :38.181   Max.   :33.310  
#>  NAs    :46       NAs    :46       NAs    :46
```

It’s important to understand `na.bridge` behaves like `na.rm`;
\<NA\>-values are completely discarded during the calculation of the
indicator. This means indicator is calculated based on the last observed
values; this is best illustrated using a simple indicator:

``` r

set.seed(1903)
actual <- runif(
  n = 10,
  min = 150,
  max = 200
)

observed <- c(actual[1:4], NA, actual[6:10])

cbind(
  "actual(2)"   = talib::SMA(x = actual,   timePeriod = 2L, na.bridge = TRUE),
  "observed(2)" = talib::SMA(x = observed, timePeriod = 2L, na.bridge = TRUE),
  "actual(3)"   = talib::SMA(x = actual,   timePeriod = 3L, na.bridge = TRUE),
  "observed(3)" = talib::SMA(x = observed, timePeriod = 3L, na.bridge = TRUE)
)
#>       actual(2) observed(2) actual(3) observed(3)
#>  [1,]        NA          NA        NA          NA
#>  [2,]  170.7312    170.7312        NA          NA
#>  [3,]  161.4700    161.4700  168.8194    168.8194
#>  [4,]  166.1112    166.1112  163.3888    163.3888
#>  [5,]  163.8866          NA  164.2564          NA
#>  [6,]  167.1987    170.5386  167.2080    168.6910
#>  [7,]  167.9668    167.9668  165.4935    167.7201
#>  [8,]  172.6076    172.6076  173.0220    173.0220
#>  [9,]  180.6991    180.6991  174.4938    174.4938
#> [10,]  185.4844    185.4844  184.7004    184.7004
```

There are three observations to be made here. First, the length of the
indicator is preserved. Second, the missing values are re-inserted at
their original candle. Third, the indicator stabilizes and equals the
actual series when the missing value is out of the `timePeriod`.

> **NOTE:** This behaviour is different from
> [TTR](https://github.com/joshuaulrich/TTR) which will produce an error
> for non-leading \<NA\> values

## The design philosophy

When it comes to handling of missing values, this package emphasizes
freedom, flexibility and performance over safety and opinionated
algorithms. But this comes with an above average responsibility on the
end-user.

Consider the error [TTR](https://github.com/joshuaulrich/TTR) emits on
missing values. It restricts the user, and rightfully so, of finishing
the algorithm. Full stop. It forces the user to consider *why* the
values are missing.

This package will happily finish the algorithm, because it assumes this
consideration has *already* been made. And whether that assumption
holds, must be on the one running the algorithm; not the algorithm.

> **Warning:** Understand your data before you run these algorithms with
> `na.bridge = TRUE`

But `na.bridge = FALSE` by default, to nudge the end-user to consider
the *why*.
