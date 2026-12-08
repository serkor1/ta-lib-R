//! The hand-maintained lookup tables
//!
//! Everything else is mined from the TA-Lib sources; these tables
//! layer the per-indicator knowledge the sources cannot provide on
//! top: the R function name, the chart type, the family
//! classifications and the exclusions. This is the one file to
//! touch when customizing how an indicator is generated.

use crate::metadata::{MetaData, camel_case, tag_blocks, tag_text};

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
    ("CDLRISEFALL3METHODS", "rise_fall_3_methods"),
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
    ("CDLUNIQUE3RIVER",     "unique_3_river"),
    ("CDLUPSIDEGAP2CROWS",  "upside_gap_2_crows"),
    ("CDLXSIDEGAP3METHODS", "xside_gap_3_methods"),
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
    ("DOSC",      "derivative_oscillator"),
    ("DPO",       "detrended_price_oscillator"),
    ("DX",        "directional_movement_index"),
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
    ("ROGERSSATCHELL", "rogers_satchell_volatility"),
    ("RVI",            "relative_volatility_index"),
    ("RVIR",           "relative_volatility_index_refined_high_low_form"),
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
    // Rolling statistics - end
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

/// Main indicators overlay the candlestick chart itself while
/// Sub indicators get their own panel below it. Indicators absent
/// from CHART_TYPES are not chartable and get no chart methods
#[derive(Debug, PartialEq)]
pub enum ChartType {
    Main,
    Sub,
}
#[rustfmt::skip]
pub const CHART_TYPES: &[(&str, ChartType)] = &[
    // Smoothing functions (Moving averages) - start
    ("FRAMA", ChartType::Main),
    ("MAVP",  ChartType::Main),
    ("MCGD",  ChartType::Main),
    // Smoothing functions (Moving averages) - end

    // Overlap studies - start
    ("ACCBANDS",     ChartType::Main),
    ("BBANDS",       ChartType::Main),
    ("CKSP",         ChartType::Main),
    ("CPR",          ChartType::Main),
    ("DONCHIAN",     ChartType::Main),
    ("HT_TRENDLINE", ChartType::Main),
    ("ICHIMOKU",     ChartType::Main),
    ("KC",           ChartType::Main),
    ("MIDPOINT",     ChartType::Main),
    ("MIDPRICE",     ChartType::Main),
    ("SAR",          ChartType::Main),
    ("SAREXT",       ChartType::Main),
    ("SWAK_BUTTER",  ChartType::Main),
    ("SWAK_GAUSS",   ChartType::Main),
    // Overlap studies - end

    // Momentum indicators - start
    ("AC",        ChartType::Sub),
    ("ADX",       ChartType::Sub),
    ("ADXR",      ChartType::Sub),
    ("AO",        ChartType::Sub),
    ("APO",       ChartType::Sub),
    ("AROON",     ChartType::Sub),
    ("AROONOSC",  ChartType::Sub),
    ("ASI",       ChartType::Sub),
    ("BOP",       ChartType::Sub),
    ("CCI",       ChartType::Sub),
    ("CG",        ChartType::Sub),
    ("CHOP",      ChartType::Sub),
    ("CHOPTR",    ChartType::Sub),
    ("CMO",       ChartType::Sub),
    ("CMOU",      ChartType::Sub),
    ("COPPOCK",   ChartType::Sub),
    ("CRSI",      ChartType::Sub),
    ("CTI",       ChartType::Sub),
    ("DOSC",      ChartType::Sub),
    ("DPO",       ChartType::Sub),
    ("DX",        ChartType::Sub),
    ("ER",        ChartType::Sub),
    ("ERI",       ChartType::Sub),
    ("FISHER",    ChartType::Sub),
    ("FOSC",      ChartType::Sub),
    ("FRACTAL",   ChartType::Main),
    ("IBS",       ChartType::Sub),
    ("IMI",       ChartType::Sub),
    ("KDJ",       ChartType::Sub),
    ("KST",       ChartType::Sub),
    ("KSTEXT",    ChartType::Sub),
    ("MACD",      ChartType::Sub),
    ("MACDEXT",   ChartType::Sub),
    ("MACDFIX",   ChartType::Sub),
    ("MFI",       ChartType::Sub),
    ("MINUS_DI",  ChartType::Sub),
    ("MINUS_DM",  ChartType::Sub),
    ("MOM",       ChartType::Sub),
    ("PLUS_DI",   ChartType::Sub),
    ("PLUS_DM",   ChartType::Sub),
    ("PPO",       ChartType::Sub),
    ("PSO",       ChartType::Sub),
    ("QSTICK",    ChartType::Sub),
    ("ROCR",      ChartType::Sub),
    ("RSI",       ChartType::Sub),
    ("SI",        ChartType::Sub),
    ("SMI",       ChartType::Sub),
    ("STC",       ChartType::Sub),
    ("STOCH",     ChartType::Sub),
    ("STOCHF",    ChartType::Sub),
    ("STOCHRSI",  ChartType::Sub),
    ("TRIX",      ChartType::Sub),
    ("TSI",       ChartType::Sub),
    ("ULTOSC",    ChartType::Sub),
    ("VHF",       ChartType::Sub),
    ("VORTEX",    ChartType::Sub),
    ("WAD",       ChartType::Sub),
    ("WAVETREND", ChartType::Sub),
    ("WILLR",     ChartType::Sub),
    // Momentum indicators - end

    // Volume indicators - start
    ("AD",       ChartType::Sub),
    ("ADOSC",    ChartType::Sub),
    ("CMF",      ChartType::Sub),
    ("EFI",      ChartType::Sub),
    ("EMV",      ChartType::Sub),
    ("KVO",      ChartType::Sub),
    ("MARKETFI", ChartType::Sub),
    ("NVI",      ChartType::Sub),
    ("OBV",      ChartType::Sub),
    ("PVI",      ChartType::Sub),
    ("PVO",      ChartType::Sub),
    ("PVT",      ChartType::Sub),
    ("RVOL",     ChartType::Sub),
    ("VOLUME",   ChartType::Sub),
    ("VWAP",     ChartType::Main),
    // Volume indicators - end

    // Volatility indicators - start
    ("ADR",            ChartType::Sub),
    ("ATR",            ChartType::Sub),
    ("BBW",            ChartType::Sub),
    ("CVI",            ChartType::Sub),
    ("MASSI",          ChartType::Sub),
    ("NATR",           ChartType::Sub),
    ("PERCENTB",       ChartType::Sub),
    ("ROGERSSATCHELL", ChartType::Sub),
    ("RVI",            ChartType::Sub),
    ("RVIR",           ChartType::Sub),
    ("TRANGE",         ChartType::Sub),
    // Volatility indicators - end

    // Cycle indicators - start
    ("HT_DCPERIOD",  ChartType::Sub),
    ("HT_DCPHASE",   ChartType::Sub),
    ("HT_PHASOR",    ChartType::Sub),
    ("HT_SINE",      ChartType::Sub),
    ("HT_TRENDMODE", ChartType::Sub),
    ("SWAK_2PHP",    ChartType::Sub),
    ("SWAK_BP",      ChartType::Sub),
    ("SWAK_HP",      ChartType::Sub),
    // Cycle indicators - end

    // Price transforms - start
    ("AVGPRICE", ChartType::Main),
    ("HA",       ChartType::Main),
    ("MEDPRICE", ChartType::Main),
    ("TYPPRICE", ChartType::Main),
    ("WCLPRICE", ChartType::Main),
    // Price transforms - end
];

pub fn chart_type(abbreviation: &str) -> Option<&'static ChartType> {
    CHART_TYPES
        .iter()
        .find(|(alias, _)| *alias == abbreviation)
        .map(|(_, kind)| kind)
}

/// The TA-Lib moving averages and their TA_MAType index,
/// rendered via 'codegen/templates/moving_average_template.R'.
/// The index fills ${MA_TYPE} in the spec-mode list returned
/// when the MA is called without 'x' (used by e.g. stochastic()
/// to construct its smoothing lines)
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
///     TA_MAType_SSF      = 16
/// } TA_MAType;
/// 
/// All other MAType are not supported
/// downstream; ie. the underlying source function
/// do not accept it in the functions.
#[rustfmt::skip]
pub const MOVING_AVERAGES: &[(&str, &str)] = &[
    // supported MATypes
    ("SMA",     "0L"),
    ("EMA",     "1L"),
    ("WMA",     "2L"),
    ("DEMA",    "3L"),
    ("TEMA",    "4L"),
    ("TRIMA",   "5L"),
    ("KAMA",    "6L"),
    ("MAMA",    "7L"),
    ("T3",      "8L"),
    ("HMA",     "9L"),
    // NOTE:
    //     TA_MAType_DISABLED 10L
    //     TA_MAType_DEFAULT  11L
    //
    // Is defined in upstream with version
    // 0.8.3
    ("ZLEMA",   "12L"),
    ("RMA",     "13L"),
    ("VIDYA",   "14L"),
    ("ALMA",    "15L"),
    ("SSF",     "16L"),
];

/// Moving averages that are not a TA_MAType.
///
/// They are rendered and charted as moving averages, but
/// have no index to pass on, so they cannot be used as a
/// Moving Average specification; VWMA needs the volume next
/// to the price, which TA_MA() and the indicators with a
/// MAType argument have no input for.
pub const UNTYPED_MOVING_AVERAGES: &[&str] = &["VWMA"];

/// The TA_MAType index literal of a moving average;
/// None for everything that is not a moving average
pub fn ma_type(indicator: &str) -> Option<&'static str> {
    MOVING_AVERAGES
        .iter()
        .find(|(abbreviation, _)| *abbreviation == indicator)
        .map(|(_, index)| *index)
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

/// The R literal filling ${AGNOSTIC} in the pattern_ly()/
/// pattern_gg() chart markers: TRUE for the neutral patterns,
/// whose output sign is no bull/bear call. Mined from TA-Lib's
/// output flags (TA_OUT_PATTERN_BULL_BEAR) rather than listed
pub fn agnostic(f: &MetaData) -> &'static str {
    if f.has_output_flag("Pattern Bull Bear") {
        "FALSE"
    } else {
        "TRUE"
    }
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
    // Multiple output type
    "SUPERTREND",
    "SQZMOM",
    "ZIGZAG",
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
        assert_eq!(camel_case_name("CDLRISEFALL3METHODS"), "riseFall3Methods");
        assert_eq!(camel_case_name("T3"), "t3ExponentialMovingAverage");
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
