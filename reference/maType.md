# Moving Average Types

The codes of the Moving Averages that can be passed to indicators with a
Moving Average type argument, for example `maType` in
[bollinger_bands](https://serkor1.github.io/ta-lib-R/reference/bollinger_bands.md).

A Moving Average type can be passed in two ways:

- As a Moving Average type, ie. the Moving Average called without data:
  `maType = talib::SMA()`.

- As an [integer](https://rdrr.io/r/base/integer.html) code:
  `maType = 0`, or by name via `maType = talib::maType[["SMA"]]`.

## Usage

``` r
maType
```

## Format

A named [integer](https://rdrr.io/r/base/integer.html) vector of length
16.

## Details

The codes run from `0` to `15`, one for each of the 16 available Moving
Averages:

|  |  |  |  |
|----|----|----|----|
| Code | Moving Average | Function | TA-Lib |
| `0` | [SMA](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md) | [simple_moving_average](https://serkor1.github.io/ta-lib-R/reference/simple_moving_average.md) | `TA_MAType_SMA` |
| `1` | [EMA](https://serkor1.github.io/ta-lib-R/reference/exponential_moving_average.md) | [exponential_moving_average](https://serkor1.github.io/ta-lib-R/reference/exponential_moving_average.md) | `TA_MAType_EMA` |
| `2` | [WMA](https://serkor1.github.io/ta-lib-R/reference/weighted_moving_average.md) | [weighted_moving_average](https://serkor1.github.io/ta-lib-R/reference/weighted_moving_average.md) | `TA_MAType_WMA` |
| `3` | [DEMA](https://serkor1.github.io/ta-lib-R/reference/double_exponential_moving_average.md) | [double_exponential_moving_average](https://serkor1.github.io/ta-lib-R/reference/double_exponential_moving_average.md) | `TA_MAType_DEMA` |
| `4` | [TEMA](https://serkor1.github.io/ta-lib-R/reference/triple_exponential_moving_average.md) | [triple_exponential_moving_average](https://serkor1.github.io/ta-lib-R/reference/triple_exponential_moving_average.md) | `TA_MAType_TEMA` |
| `5` | [TRIMA](https://serkor1.github.io/ta-lib-R/reference/triangular_moving_average.md) | [triangular_moving_average](https://serkor1.github.io/ta-lib-R/reference/triangular_moving_average.md) | `TA_MAType_TRIMA` |
| `6` | [KAMA](https://serkor1.github.io/ta-lib-R/reference/kaufman_adaptive_moving_average.md) | [kaufman_adaptive_moving_average](https://serkor1.github.io/ta-lib-R/reference/kaufman_adaptive_moving_average.md) | `TA_MAType_KAMA` |
| `7` | [MAMA](https://serkor1.github.io/ta-lib-R/reference/mesa_adaptive_moving_average.md) | [mesa_adaptive_moving_average](https://serkor1.github.io/ta-lib-R/reference/mesa_adaptive_moving_average.md) | `TA_MAType_MAMA` |
| `8` | [T3](https://serkor1.github.io/ta-lib-R/reference/t3_exponential_moving_average.md) | [t3_exponential_moving_average](https://serkor1.github.io/ta-lib-R/reference/t3_exponential_moving_average.md) | `TA_MAType_T3` |
| `9` | [HMA](https://serkor1.github.io/ta-lib-R/reference/hull_moving_average.md) | [hull_moving_average](https://serkor1.github.io/ta-lib-R/reference/hull_moving_average.md) | `TA_MAType_HMA` |
| `10` | [ZLEMA](https://serkor1.github.io/ta-lib-R/reference/zero_lag_exponential_moving_average.md) | [zero_lag_exponential_moving_average](https://serkor1.github.io/ta-lib-R/reference/zero_lag_exponential_moving_average.md) | `TA_MAType_ZLEMA` |
| `11` | [RMA](https://serkor1.github.io/ta-lib-R/reference/wilder_smoothed_moving_average.md) | [wilder_smoothed_moving_average](https://serkor1.github.io/ta-lib-R/reference/wilder_smoothed_moving_average.md) | `TA_MAType_RMA` |
| `12` | [VIDYA](https://serkor1.github.io/ta-lib-R/reference/variable_index_dynamic_moving_average.md) | [variable_index_dynamic_moving_average](https://serkor1.github.io/ta-lib-R/reference/variable_index_dynamic_moving_average.md) | `TA_MAType_VIDYA` |
| `13` | [ALMA](https://serkor1.github.io/ta-lib-R/reference/arnaud_legoux_moving_average.md) | [arnaud_legoux_moving_average](https://serkor1.github.io/ta-lib-R/reference/arnaud_legoux_moving_average.md) | `TA_MAType_ALMA` |
| `14` | [SSF](https://serkor1.github.io/ta-lib-R/reference/ehlers_supersmoother_filter.md) | [ehlers_supersmoother_filter](https://serkor1.github.io/ta-lib-R/reference/ehlers_supersmoother_filter.md) | `TA_MAType_SSF` |
| `15` | [USF](https://serkor1.github.io/ta-lib-R/reference/ehlers_ultimate_smoother.md) | [ehlers_ultimate_smoother](https://serkor1.github.io/ta-lib-R/reference/ehlers_ultimate_smoother.md) | `TA_MAType_USF` |

The codes are **not** the values of `TA_MAType` in TA-Lib, which are not
consecutive; each code is mapped to its TA-Lib counterpart before it is
passed on.

## See also

Other Utility:
[`lookback()`](https://serkor1.github.io/ta-lib-R/reference/lookback.md),
[`print.TA()`](https://serkor1.github.io/ta-lib-R/reference/print.TA.md)

## Examples

``` r
## the available Moving Averages
## and their codes
talib::maType
#>   SMA   EMA   WMA  DEMA  TEMA TRIMA  KAMA  MAMA    T3   HMA ZLEMA   RMA VIDYA 
#>     0     1     2     3     4     5     6     7     8     9    10    11    12 
#>  ALMA   SSF   USF 
#>    13    14    15 

## the following calls
## are equivalent
x <- talib::bollinger_bands(talib::BTC, maType = talib::EMA())
y <- talib::bollinger_bands(talib::BTC, maType = talib::maType[["EMA"]])
z <- talib::bollinger_bands(talib::BTC, maType = 1)

all.equal(x, y)
#> [1] TRUE
all.equal(x, z)
#> [1] TRUE
```
