//! The hand-maintained lookup tables
//!
//! Everything else is mined from the TA-Lib sources; these tables
//! layer the per-indicator knowledge the sources cannot provide on
//! top: the R function name, the family classifications and
//! the exclusions. This is the one file to
//! touch when customizing how an indicator is generated.

use crate::metadata::{camel_case, tag_blocks, tag_text};

/// Maps <Abbreviation> to snake_case indicator names
/// and defaults to <Abbreviation>
#[rustfmt::skip]
pub const FUNCTION_NAMES: &[(&str, &str)] = &[
    // Smoothing functions (Moving averages) - start
    ("KAMA",  "kaufman_adaptive_moving_average"),
    ("HMA",   "hull_moving_average"),
    ("ALMA",  "arnaud_legoux_moving_average"),
    ("MAMA",  "mesa_adaptive_moving_average"),
    ("DEMA",  "double_exponential_moving_average"),
    ("EMA",   "exponential_moving_average"),
    ("SMA",   "simple_moving_average"),
    ("T3",    "t3_exponential_moving_average"),
    ("TEMA",  "triple_exponential_moving_average"),
    ("VWMA",  "volume_weighted_moving_average"),
    ("WMA",   "weighted_moving_average"),
    ("TRIMA", "triangular_moving_average"),
    ("RMA",   "wilder_smoothed_moving_average"),
    ("VIDYA", "variable_index_dynamic_moving_average"),
    ("ZLEMA", "zero_lag_exponential_moving_average"),
    ("MAVP",  "variable_moving_average_period"),
    ("FRAMA", "fractal_adaptive_moving_average"),
    ("MCGD",  "mcginley_dynamic"),
    ("SSF",   "ehlers_supersmoother_filter"),
    ("SINWMA","sine_weighted_moving_average"),
    ("SWMA",  "symmetrically_weighted_moving_average"),
    // Smoothing functions (Moving averages) - end

    // Candlestick patterns - start
    ("CDL2CROWS",           "two_crows"),
    ("CDL3BLACKCROWS",      "three_black_crows"),
    ("CDL3INSIDE",          "three_inside"),
    ("CDL3LINESTRIKE",      "three_line_strike"),
    ("CDL3OUTSIDE",         "three_outside"),
    ("CDL3STARSINSOUTH",    "three_stars_in_the_south"),
    ("CDL3WHITESOLDIERS",   "three_white_soldiers"),
    ("CDLABANDONEDBABY",    "abandoned_baby"),
    ("CDLADVANCEBLOCK",     "advance_block"),
    ("CDLBELTHOLD",         "belt_hold"),
    ("CDLBREAKAWAY",        "break_away"),
    ("CDLCLOSINGMARUBOZU",  "closing_marubozu"),
    ("CDLCONCEALBABYSWALL", "concealing_baby_swallow"),
    ("CDLCOUNTERATTACK",    "counter_attack"),
    ("CDLDARKCLOUDCOVER",   "dark_cloud_cover"),
    ("CDLDOJI",             "doji"),
    ("CDLDOJISTAR",         "doji_star"),
    ("CDLDRAGONFLYDOJI",    "dragonfly_doji"),
    ("CDLENGULFING",        "engulfing"),
    ("CDLEVENINGDOJISTAR",  "evening_doji_star"),
    ("CDLEVENINGSTAR",      "evening_star"),
    ("CDLGAPSIDESIDEWHITE", "gaps_side_white"),
    ("CDLGRAVESTONEDOJI",   "gravestone_doji"),
    ("CDLHAMMER",           "hammer"),
    ("CDLHANGINGMAN",       "hanging_man"),
    ("CDLHARAMI",           "harami"),
    ("CDLHARAMICROSS",      "harami_cross"),
    ("CDLHIGHWAVE",         "high_wave"),
    ("CDLHIKKAKE",          "hikkake"),
    ("CDLHIKKAKEMOD",       "hikkake_mod"),
    ("CDLHOMINGPIGEON",     "homing_pigeon"),
    ("CDLIDENTICAL3CROWS",  "three_identical_crows"),
    ("CDLINNECK",           "in_neck"),
    ("CDLINVERTEDHAMMER",   "inverted_hammer"),
    ("CDLKICKING",          "kicking"),
    ("CDLKICKINGBYLENGTH",  "kicking_by_length"),
    ("CDLLADDERBOTTOM",     "ladder_bottom"),
    ("CDLLONGLEGGEDDOJI",   "long_legged_doji"),
    ("CDLLONGLINE",         "long_line"),
    ("CDLMARUBOZU",         "marubozu"),
    ("CDLMATCHINGLOW",      "matching_low"),
    ("CDLMATHOLD",          "mat_hold"),
    ("CDLMORNINGDOJISTAR",  "morning_doji_star"),
    ("CDLMORNINGSTAR",      "morning_star"),
    ("CDLONNECK",           "on_neck"),
    ("CDLPIERCING",         "piercing"),
    ("CDLRICKSHAWMAN",      "rickshaw_man"),
    ("CDLRISEFALL3METHODS", "rise_fall_three_methods"),
    ("CDLSEPARATINGLINES",  "separating_lines"),
    ("CDLSHOOTINGSTAR",     "shooting_star"),
    ("CDLSHORTLINE",        "short_line"),
    ("CDLSPINNINGTOP",      "spinning_top"),
    ("CDLSTALLEDPATTERN",   "stalled_pattern"),
    ("CDLSTICKSANDWICH",    "stick_sandwich"),
    ("CDLTAKURI",           "takuri"),
    ("CDLTASUKIGAP",        "tasuki_gap"),
    ("CDLTHRUSTING",        "thrusting"),
    ("CDLTRISTAR",          "tristar"),
    ("CDLUNIQUE3RIVER",     "unique_three_river"),
    ("CDLUPSIDEGAP2CROWS",  "upside_gap_two_crows"),
    ("CDLXSIDEGAP3METHODS", "xside_gap_three_methods"),
    // Candlestick patterns - end

    // Overlap studies - start
    ("ACCBANDS",     "acceleration_bands"),
    ("BBANDS",       "bollinger_bands"),
    ("CKSP",         "chande_kroll_stop"),
    ("CE",           "chandelier_exit"),
    ("CPR",          "central_pivot_range"),
    ("DONCHIAN",     "donchian_channels"),
    ("HT_TRENDLINE", "trendline"),
    ("ICHIMOKU",     "ichimoku_kinko_hyo"),
    ("KC",           "keltner_channels"),
    ("MAENV",        "moving_average_envelope"),
    ("MIDPOINT",     "midpoint_period"),
    ("MIDPRICE",     "midpoint_price"),
    ("SAR",          "parabolic_stop_and_reverse"),
    ("SAREXT",       "extended_parabolic_stop_and_reverse"),
    ("SUPERTREND",   "supertrend"),
    ("SWAK_BUTTER",  "swiss_army_knife_butterworth_filter"),
    ("SWAK_GAUSS",   "swiss_army_knife_gaussian_filter"),
    ("ZIGZAG",       "zig_zag"),
    ("ALLIGATOR",    "williams_alligator"),
    ("USF",          "ehlers_ultimate_smoother"),
    // Overlap studies - end

    // Momentum indicators - start
    ("AC",        "accelerator_decelerator_oscillator"),
    ("ADX",       "average_directional_movement_index"),
    ("ADXR",      "average_directional_movement_index_rating"),
    ("AO",        "awesome_oscillator"),
    ("APO",       "absolute_price_oscillator"),
    ("AROON",     "aroon"),
    ("AROONOSC",  "aroon_oscillator"),
    ("ASI",       "wilder_accumulative_swing_index"),
    ("BOP",       "balance_of_power"),
    ("CCI",       "commodity_channel_index"),
    ("CG",        "center_of_gravity_oscillator"),
    ("CHOP",      "choppiness_index"),
    ("CHOPTR",    "choppiness_index_true_range_box"),
    ("CMO",       "chande_momentum_oscillator"),
    ("CMOU",      "unsmoothed_chande_momentum_oscillator"),
    ("COPPOCK",   "coppock_curve"),
    ("CRSI",      "connors_relative_strength_index"),
    ("CTI",       "correlation_trend_indicator"),
    ("DISPARITY", "disparity_index"),
    ("DOSC",      "derivative_oscillator"),
    ("DPO",       "detrended_price_oscillator"),
    ("DX",        "directional_movement_index"),
    ("LRSI",      "ehlers_laguerre_relative_strength_index"),
    ("UNIOSC",    "ehlers_universal_oscillator"),
    ("ER",        "kaufman_efficiency_ratio"),
    ("ERI",       "elder_ray_index"),
    ("FISHER",    "fisher_transform"),
    ("FOSC",      "forecast_oscillator"),
    ("FRACTAL",   "williams_fractal"),
    ("GATOR",     "gator_oscillator"),
    ("IBS",       "internal_bar_strength"),
    ("IMI",       "intraday_movement_index"),
    ("KDJ",       "kdj_stochastic"),
    ("KST",       "know_sure_thing"),
    ("KSTEXT",    "know_sure_thing_with_controllable_ma_type"),
    ("MACD",      "moving_average_convergence_divergence"),
    ("MACDEXT",   "extended_moving_average_convergence_divergence"),
    ("MACDFIX",   "fixed_moving_average_convergence_divergence"),
    ("MACDV",     "moving_average_convergence_divergence_volatility_normalised_momentum"),
    ("MFI",       "money_flow_index"),
    ("MINUS_DI",  "minus_directional_indicator"),
    ("MINUS_DM",  "minus_directional_movement"),
    ("MOM",       "momentum"),
    ("PLUS_DI",   "plus_directional_indicator"),
    ("PLUS_DM",   "plus_directional_movement"),
    ("PPO",       "percentage_price_oscillator"),
    ("PSO",       "premier_stochastic_oscillator"),
    ("PSY",       "psychological_line"),
    ("QSTICK",    "qstick"),
    ("ROCR",      "ratio_of_change"),
    ("RSI",       "relative_strength_index"),
    ("SI",        "wilder_swing_index"),
    ("SMI",       "stochastic_momentum_index"),
    ("SQZMOM",    "squeeze_momentum_and_level"),
    ("STC",       "schaff_trend_cycle"),
    ("STOCH",     "stochastic"),
    ("STOCHF",    "fast_stochastic"),
    ("STOCHRSI",  "stochastic_relative_strength_index"),
    ("TRIX",      "triple_exponential_average"),
    ("TSI",       "true_strength_index"),
    ("ULTOSC",    "ultimate_oscillator"),
    ("VHF",       "vertical_horizontal_filter"),
    ("VORTEX",    "vortex_indicator"),
    ("WAD",       "williams_accumulation_distribution"),
    ("WAVETREND", "wavetrend_oscillator"),
    ("WILLR",     "williams_oscillator"),
    // Momentum indicators - end

    // Volume indicators - start
    ("AD",       "chaikin_accumulation_distribution_line"),
    ("ADOSC",    "chaikin_accumulation_distribution_oscillator"),
    ("CMF",      "chaikin_money_flow"),
    ("EFI",      "elders_force_index"),
    ("EMV",      "arms_ease_of_movement"),
    ("KVO",      "klinger_volume_oscillator"),
    ("MARKETFI", "market_facilitation_index"),
    ("NVI",      "negative_volume_index"),
    ("OBV",      "on_balance_volume"),
    ("PVI",      "positive_volume_index"),
    ("PVO",      "percentage_volume_oscillator"),
    ("PVT",      "price_volume_trend"),
    ("RVOL",     "relative_volume"),
    ("VWAP",     "volume_weighted_average_price"),
    // Volume indicators - end

    // Volatility indicators - start
    ("ADR",            "average_day_range"),
    ("ATR",            "average_true_range"),
    ("BBW",            "bollinger_bandwidth"),
    ("CVI",            "chaikins_volatility"),
    ("MASSI",          "mass_index"),
    ("NATR",           "normalized_average_true_range"),
    ("PERCENTB",       "bollinger_bands_percent_b"),
    ("MAXDD",          "rolling_maximum_drawdown"),
    ("ROGERSSATCHELL", "rogers_satchell_volatility"),
    ("RVI",            "relative_volatility_index"),
    ("RVIR",           "relative_volatility_index_refined_high_low_form"),
    ("HV",             "historical_volatility"),
    ("TRANGE",         "true_range"),
    ("ULCER_ROLL",     "ulcer_index_rolling_high"),
    ("ULCER",          "ulcer_index"),
    // Volatility indicators - end

    // Cycle indicators - start
    ("HT_DCPERIOD",  "dominant_cycle_period"),
    ("HT_DCPHASE",   "dominant_cycle_phase"),
    ("HT_PHASOR",    "phasor_components"),
    ("HT_SINE",      "sine_wave"),
    ("HT_TRENDMODE", "trend_cycle_mode"),
    ("SWAK_2PHP",    "swiss_army_knife_two_pole_high_pass_filter"),
    ("SWAK_BP",      "swiss_army_knife_band_pass_filter"),
    ("SWAK_HP",      "swiss_army_knife_high_pass_filter"),
    ("ROOFING",      "ehlers_roofing_filter"),
    // Cycle indicators - end

    // Price transforms - start
    ("AVGDEV",   "average_deviation"),
    ("AVGPRICE", "average_price"),
    ("HA",       "heikin_ashi_candles"),
    ("MEDPRICE", "median_price"),
    ("TYPPRICE", "typical_price"),
    ("WCLPRICE", "weighted_close_price"),
    // Price transforms - end

    // Rolling statistics - start
    ("BETA",        "rolling_beta"),
    ("CORREL",      "rolling_correlation"),
    ("CUMSUM",      "rolling_cumulative_sum"),
    ("KURTOSIS",    "rolling_excess_kurtosis"),
    ("MAX",         "rolling_maximum"),
    ("MEDIAN",      "rolling_median"),
    ("MIN",         "rolling_minimum"),
    ("PERCENTILE",  "rolling_percentile"),
    ("PERCENTRANK", "rolling_percent_rank"),
    ("STDDEV",      "rolling_standard_deviation"),
    ("SUM",         "rolling_sum"),
    ("VAR",         "rolling_variance"),
    ("SHARPE",      "rolling_sharpe_ratio"),
    ("SKEW",        "rolling_skewness"),
    ("SORTINO",     "rolling_sortino_ratio"),
    ("ZSCORE",      "rolling_zscore"),
    // Rolling statistics - end
];

/// Maps <Abbreviation> to custom output names, one per
/// output array in the order of the TA-Lib prototype,
/// e.g. ("BBANDS", &["Upper", "Middle", "Lower"])
///
/// Takes precedence over every other output name
#[rustfmt::skip]
pub const CUSTOM_NAMES: &[(&str, &[&str])] = &[
    // NOTE: Oscillator is not easy to spell
    //       - Maybe shorten to Osc? Or rely on autocomplete
    //         and let non-interactive users be on their own.
    ("CE",                  &["LongStop", "ShortStop"]),
    ("WILLR",               &["WilliamsR"]),
    ("SAREXT",              &["SAR"]),
    ("PSY",                 &["PsychologicalLine"]),
    ("MACDV",               &["MACD", "MACDSignal", "MACDHist"]),
    ("NATR",                &["NATR"]),
    ("MIDPOINT",            &["Midpoint"]),
    ("MIDPRICE",            &["MidpointPrice"]),
    ("MEDPRICE",            &["MedianPrice"]),
    ("MASSI",               &["MassIndex"]),
    ("IBS",                 &["InternalBarStrength"]),
    ("HA",                  &["Open", "High", "Low", "Close"]),
    ("EMV",                 &["EaseOfMovement"]),
    ("EFI",                 &["ForceIndex"]),
    ("ER",                  &["KaufmanEfficiencyRatio"]),
    ("COPPOCK",             &["CoppockCurve"]),
    ("CG",                  &["CenterOfGravityOscillator"]),
    ("AO",                  &["AwesomeOscillator"]),
    ("ASI",                 &["WilderAccumulativeSwingIndex"]),
    ("AROONOSC",            &["AroonOscillator"]),
    ("CHOP",                &["ChoppinessIndex"]),
    ("CHOPTR",              &["ChoppinessIndex"]),
    ("DOSC",                &["DerivativeOscillator"]),
    ("FOSC",                &["ForecastOscillator"]),
    ("HT_DCPERIOD",         &["DominantCyclePeriod"]),
    ("HT_DCPHASE",          &["DominantCyclePhase"]),
    ("HT_TRENDLINE",        &["Trendline"]),
    ("HT_TRENDMODE",        &["TrendMode"]),
    ("ULCER",               &["UlcerIndex"]),
    ("ULCER_ROLL",          &["UlcerIndexRollingHigh"]),
    ("PERCENTB",            &["PercentB"]),
    ("BBW",                 &["BollingerBandWidth"]), // Or BandWidth? Its already given that its the bollinger bands
    ("SI",                  &["SwingIndex"]),
    ("ROGERSSATCHELL",      &["RogersSatchellVolatility"]),
    ("QSTICK",              &["Qstick"]), 
    // Source: https://corporatefinanceinstitute.com/resources/capital_markets/qstick-indicator/
    ("PLUS_DI",             &["PlusDirectionalIndicator"]),
    ("PLUS_DM",             &["PlusDirectionalMovement"]),
    ("MINUS_DI",            &["MinusDirectionalIndicator"]),
    ("MINUS_DM",            &["MinusDirectionalMovement"]),
    ("VORTEX",              &["PlusVortexIndicator", "MinusVortexIndicator"]),
    // NOTE to self: Why Not MinusDirectionalIndex then
    //               calling MINUS_DI and PLUS_DI wont have any
    //               issues on cbind() - but is that on me, or the user? ¯\_(ツ)_/¯
    // Or maybe PlusIndex, PlusMovement, MinusIndex and MinusMovement?
    ("KDJ",                 &["KLine", "DLine", "JLine"]),
    // Source: https://www.liberatedstocktrader.com/kdj-indicator/
    // TODO: Consider opening an issue upstream in streamlining
    //       out* naming
    ("SWAK_2PHP",           &["TwoPoleHighPassFilter"]),
    ("SWAK_BP",             &["BandPassFilter"]),
    ("SWAK_BUTTER",         &["ButterworthFilter"]),
    ("SWAK_GAUSS",          &["GaussianFilter"]),
    ("SWAK_HP",             &["HighPassFilter"]),
    ("WAVETREND",           &["WaveTrend", "WaveTrendSignal"]), // See https://www.tradingview.com/script/2KE8wTuF-Indicator-WaveTrend-Oscillator-WT/
    ("ZIGZAG",              &["ZigZag", "Trend", "PivotIndex"]),
    // All digits are spellec out:
    ("CDLHIKKAKEMOD",       &["ModifiedHikkake"]), // Its a modified Hikakke
    ("CDLXSIDEGAP3METHODS", &["GapThreeMethods"]),
    ("CDLRISEFALL3METHODS", &["RiseFallThreeMethods"]),
    ("CDLUNIQUE3RIVER",     &["UniqueThreeRiver"]),
    ("CDLUPSIDEGAP2CROWS",  &["UpsideGapTwoCrows"]),
    ("CDLBREAKAWAY",        &["Breakaway"]), // One word
    ("CDLCOUNTERATTACK",    &["Counterattack"]), // One work
    ("CDLGAPSIDESIDEWHITE", &["GapSideBySideWhite"]),
    // Uncommon abbreviations
    ("AC",                  &["AcceleratorOscillator"]),
    ("AD",                  &["AccumulationDistribution"]),
    ("ADR",                 &["AverageDayRange"]),
    ("CMOU",                &["UnsmoothedCMO"]),
    ("CRSI",                &["ConnorsRSI"]),
    ("CTI",                 &["CorrelationTrendIndicator"]),
    ("CVI",                 &["ChaikinVolatility"]),
    ("DPO",                 &["DetrendedPriceOscillator"]),
    ("IMI",                 &["IntradayMomentumIndex"]),
    ("KST",                 &["KST", "KSTSignal"]),
    ("KSTEXT",              &["KST", "KSTSignal"]),
    ("KVO",                 &["KlingerOscillator", "KlingerOscillatorSignal"]),
    ("NVI",                 &["NegativeVolumeIndex"]),
    ("PVI",                 &["PositiveVolumeIndex"]),
    ("PSO",                 &["PremierStochasticOscillator"]),
    ("PVT",                 &["PriceVolumeTrend"]),
    ("ROCR",                &["RateOfChangeRatio"]),
    ("RVI",                 &["RelativeVolatilityIndex"]),
    ("RVIR",                &["RefinedRelativeVolatilityIndex"]),
    ("RVOL",                &["RelativeVolume"]),
    ("STC",                 &["SchaffTrendCycle"]),
    ("VHF",                 &["VerticalHorizontalFilter"]),
    ("WAD",                 &["WilliamsAccumulationDistribution"]),
    ("ADOSC",               &["ChaikinOscillator"]),
    ("MARKETFI",            &["MarketFacilitationIndex"]),
    ("TRANGE",              &["TrueRange"]),
    ("ULTOSC",              &["UltimateOscillator"]),
    ("DISPARITY",           &["DisparityIndex"]),
    ("HV",                  &["HistoricalVolatility"]),
    ("ROOFING",             &["RoofingFilter"]),
    ("USF",                 &["EhlersUltimateSmoother"]),
    ("LRSI",                &["LRSI"])
];

/// The snake_case R name of an indicator,
/// e.g. BBANDS -> bollinger_bands
pub fn function_name(abbreviation: &str) -> &str {
    FUNCTION_NAMES
        .iter()
        .find(|(alias, _)| *alias == abbreviation)
        .map(|(_, fun)| *fun)
        .unwrap_or(abbreviation)
}

/// The camelCase R name of an indicator,
/// e.g. BBANDS -> bollingerBands
pub fn camel_case_name(abbreviation: &str) -> String {
    camel_case(function_name(abbreviation))
}

/// The PascalCase R name of an indicator,
/// e.g. CDLMORNINGSTAR -> MorningStar
pub fn pascal_case_name(abbreviation: &str) -> String {
    let camel = camel_case_name(abbreviation);
    let mut chars = camel.chars();

    chars
        .next()
        .map(|c| c.to_ascii_uppercase().to_string() + chars.as_str())
        .unwrap_or_default()
}

/// The TA-Lib moving averages and their TA_MAType value in
/// TA-Lib, rendered via 'codegen/templates/moving_average_template.R'.
///
/// The supported moving averages from
/// TA-Lib are as follows (v0.8.5):
///
/// typedef enum {
///     TA_MAType_SMA      =  0,
///     TA_MAType_EMA      =  1,
///     TA_MAType_WMA      =  2,
///     TA_MAType_DEMA     =  3,
///     TA_MAType_TEMA     =  4,
///     TA_MAType_TRIMA    =  5,
///     TA_MAType_KAMA     =  6,
///     TA_MAType_MAMA     =  7,
///     TA_MAType_T3       =  8,
///     TA_MAType_HMA      =  9,
///     TA_MAType_DISABLED = 10,
///     TA_MAType_DEFAULT  = 11,
///     TA_MAType_ZLEMA    = 12,
///     TA_MAType_RMA      = 13,
///     TA_MAType_VIDYA    = 14,
///     TA_MAType_ALMA     = 15,
///     TA_MAType_SSF      = 16,
///     TA_MAType_USF      = 17
/// } TA_MAType;
///
/// The wrapper does not expose the TA-Lib values: DISABLED and
/// DEFAULT are not supported, and leave a gap in the numbering.
/// The *position* in this table is the normalized code the R
/// side works with (0:(N_MA - 1), SMA = 0, ..., SSF = 14); it
/// fills ${MA_TYPE} in the spec-mode list returned when the MA
/// is called without 'x', and the defaults of the MAType formals.
/// The generated 'src/MAType.h' maps the normalized code back
/// to its TA_MAType on the C side, and the generated
/// 'R/MAType.R' documents the codes (see matype.rs).
///
/// The TA-Lib value is only used to translate the MAType
/// defaults of 'ta_func_api.xml' into normalized codes.
///
/// All other MAType are not supported
/// downstream; ie. the underlying source function
/// do not accept it in the functions.
#[rustfmt::skip]
pub const MOVING_AVERAGES: &[(&str, u32)] = &[
    // supported MATypes
    ("SMA",     0),
    ("EMA",     1),
    ("WMA",     2),
    ("DEMA",    3),
    ("TEMA",    4),
    ("TRIMA",   5),
    ("KAMA",    6),
    ("MAMA",    7),
    ("T3",      8),
    ("HMA",     9),
    // NOTE:
    //     TA_MAType_DISABLED 10
    //     TA_MAType_DEFAULT  11
    //
    // Is defined in upstream with version
    // 0.8.3
    ("ZLEMA",   12),
    ("RMA",     13),
    ("VIDYA",   14),
    ("ALMA",    15),
    ("SSF",     16),
    ("USF",     17)
];

/// Moving averages that are not a TA_MAType.
///
/// They are rendered as moving averages, but
/// have no index to pass on, so they cannot be used as a
/// Moving Average specification; VWMA needs the volume next
/// to the price, which TA_MA() and the indicators with a
/// MAType argument have no input for.
pub const UNTYPED_MOVING_AVERAGES: &[&str] = &["VWMA"];

/// The normalized code of a moving average, ie. its position
/// in MOVING_AVERAGES; None for everything that is not a
/// moving average with a TA_MAType
pub fn ma_type(indicator: &str) -> Option<usize> {
    MOVING_AVERAGES
        .iter()
        .position(|(abbreviation, _)| *abbreviation == indicator)
}

/// The normalized code of a TA_MAType value in TA-Lib,
/// e.g. 13 (TA_MAType_RMA) -> 11; None for the values that
/// are not supported (DISABLED, DEFAULT) or unknown
pub fn normalized_ma_type(talib: u32) -> Option<usize> {
    MOVING_AVERAGES
        .iter()
        .position(|(_, value)| *value == talib)
}

/// Returns true if the indicator is rendered as a
/// moving average, with or without a TA_MAType index
pub fn is_moving_average(indicator: &str) -> bool {
    ma_type(indicator).is_some() || UNTYPED_MOVING_AVERAGES.contains(&indicator)
}

/// Returns true if the indicator is
/// a candlestick pattern
pub fn is_candlestick(indicator: &str) -> bool {
    indicator.starts_with("CDL")
}

/// Indicators excluded from porting altogether, by TA-Lib
/// abbreviation: filtered out of both the C wrapper generation
/// (src/TA-Lib.h) and the R wrapper generation (R/ta_*.R)
pub const EXCLUDED_INDICATORS: &[&str] = &[
    "MA",
    "ROC",
    "ROCP",
    "ROCR100",
    "LINEARREG",
    "LINEARREG_ANGLE",
    "LINEARREG_SLOPE",
    "LINEARREG_INTERCEPT",
    "TSF",
    // Math operators
    "ADD",
    "DIV",
    "MAXINDEX",
    "MININDEX",
    "MINMAX",
    "MINMAXINDEX",
    "MULT",
    "SUB",
];

/// GroupIds excluded from generation altogether;
/// R already ships vectorized math (sqrt, log, sin, ...)
/// so the Math Transform indicators are redundant
pub const EXCLUDED_GROUPS: &[&str] = &["Math Transform"];

/// Returns true if the indicator should be
/// skipped by the generators
pub fn is_excluded(indicator: &str) -> bool {
    EXCLUDED_INDICATORS.contains(&indicator)
}

/// All excluded abbreviations, listed directly or via their GroupId;
/// mined from 'src/ta-lib/ta_func_api.xml' since the C generation
/// inputs (ta_func_list.txt, ta_func.h) carry no group information
pub fn excluded_indicators(xml: &str) -> Vec<String> {
    tag_blocks(xml, "FinancialFunction")
        .iter()
        .filter(|block| EXCLUDED_GROUPS.contains(&tag_text(block, "GroupId").expect("GroupId")))
        .map(|block| {
            tag_text(block, "Abbreviation")
                .expect("Abbreviation")
                .to_string()
        })
        .chain(EXCLUDED_INDICATORS.iter().map(|s| s.to_string()))
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn function_name_falls_back_to_abbreviation() {
        assert_eq!(function_name("BBANDS"), "bollinger_bands");
        assert_eq!(function_name("NOT_A_REAL_FUNC"), "NOT_A_REAL_FUNC");
    }

    #[test]
    fn camel_case_name_derives_from_snake_case() {
        assert_eq!(camel_case_name("BBANDS"), "bollingerBands");
        assert_eq!(camel_case_name("RSI"), "relativeStrengthIndex");
        assert_eq!(
            camel_case_name("CDLRISEFALL3METHODS"),
            "riseFallThreeMethods"
        );
        assert_eq!(camel_case_name("T3"), "t3ExponentialMovingAverage");
    }

    #[test]
    fn pascal_case_name_derives_from_snake_case() {
        assert_eq!(pascal_case_name("CDLDOJI"), "Doji");
        assert_eq!(pascal_case_name("CDLMORNINGSTAR"), "MorningStar");
        assert_eq!(pascal_case_name("TYPPRICE"), "TypicalPrice");
        assert_eq!(pascal_case_name("WCLPRICE"), "WeightedClosePrice");
    }

    #[test]
    fn normalizes_ma_types() {
        // the normalized codes are gapless positions
        assert_eq!(ma_type("SMA"), Some(0));
        assert_eq!(ma_type("HMA"), Some(9));
        assert_eq!(ma_type("ZLEMA"), Some(10));
        assert_eq!(ma_type("SSF"), Some(MOVING_AVERAGES.len() - 1));
        assert_eq!(ma_type("VWMA"), None);

        // TA-Lib values translate to their normalized code;
        // DISABLED (10) and DEFAULT (11) are not supported
        assert_eq!(normalized_ma_type(9), Some(9));
        assert_eq!(normalized_ma_type(10), None);
        assert_eq!(normalized_ma_type(11), None);
        assert_eq!(normalized_ma_type(13), Some(11));
        assert_eq!(normalized_ma_type(16), Some(14));
    }

    #[test]
    fn moving_averages_match_ta_defs() {
        // every TA_MAType of the bundled TA-Lib, except DISABLED
        // and DEFAULT, is listed with its value and in order
        let defs = std::fs::read_to_string(concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/../src/ta-lib/include/ta_defs.h"
        ))
        .expect("read ta_defs.h");

        let mined: Vec<(String, u32)> = defs
            .lines()
            .filter_map(|line| {
                let (name, value) = line.trim().strip_prefix("TA_MAType_")?.split_once('=')?;
                Some((
                    name.trim().to_string(),
                    value.trim().trim_end_matches(',').parse().ok()?,
                ))
            })
            .filter(|(name, _)| name != "DISABLED" && name != "DEFAULT")
            .collect();

        let listed: Vec<(String, u32)> = MOVING_AVERAGES
            .iter()
            .map(|(name, value)| (name.to_string(), *value))
            .collect();

        assert_eq!(mined, listed);
    }

    #[test]
    fn excludes_by_group() {
        let xml = "\
<FinancialFunction>
    <Abbreviation>ACOS</Abbreviation>
    <GroupId>Math Transform</GroupId>
</FinancialFunction>
<FinancialFunction>
    <Abbreviation>ADD</Abbreviation>
    <GroupId>Math Operators</GroupId>
</FinancialFunction>
<FinancialFunction>
    <Abbreviation>BBANDS</Abbreviation>
    <GroupId>Overlap Studies</GroupId>
</FinancialFunction>";

        let excluded = excluded_indicators(xml);

        // group-mined abbreviations are in, the rest are not
        assert!(excluded.contains(&"ACOS".to_string()));
        assert!(excluded.contains(&"ADD".to_string()));
        assert!(!excluded.contains(&"BBANDS".to_string()));

        // the name-based list is chained in
        for name in EXCLUDED_INDICATORS {
            assert!(excluded.contains(&name.to_string()));
        }
    }
}
