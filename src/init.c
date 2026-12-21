// init.c
//
// Description:
//    This is where TA-Lib.h is being ported to
//    R, and is the workhorse of the R package.
//
// Author: Serkan Korkmaz
#include "crossover.h"
#include "leading-NA.h"
#include "names.h"
#include "routines.h"
#include "ta_libc.h"
#include "utils.h"
#include "wrapper.h"
#include <R_ext/Rdynload.h>
#include <Rinternals.h>
#include <limits.h>

// TA_DECLARATION / TA_LOOKBACK_DECLARATION emit the forward declarations
// (prototypes) for the mined TA-Lib entry points. They reuse the signatures
// from wrapper.h, so each prototype tracks its TA_WRAPPER-generated
// definition.
#define TA_DECLARATION(NAME, INPUTS, OPTIONS, OUTPUTS, KIND)                   \
  extern TA_SIGNATURE(NAME, INPUTS, OPTIONS, KIND);
#define TA_LOOKBACK_DECLARATION(NAME, OPTIONS)                                 \
  extern TA_LOOKBACK_SIGNATURE(NAME, OPTIONS);

// forward declaration of all
// mined TA-Lib functions (indicator + lookback)
#define TA_INDICATOR(...) TA_DECLARATION(__VA_ARGS__)
#define TA_LOOKBACK(...) TA_LOOKBACK_DECLARATION(__VA_ARGS__)
#include "TA-Lib.h"
#undef TA_INDICATOR
#undef TA_LOOKBACK

// construct TA-Lib wrappers (indicator + lookback)
#define TA_INDICATOR(...) TA_WRAPPER(__VA_ARGS__)
#define TA_LOOKBACK(...) TA_LOOKBACK_WRAPPER(__VA_ARGS__)
#include "TA-Lib.h"
#undef TA_INDICATOR
#undef TA_LOOKBACK

// TA_REGISTRATION / TA_LOOKBACK_REGISTRATION emit the R_CallMethodDef rows.
// The arity comes from wrapper.h, next to the signature it has to match:
//   indicator = #inputs + #options + 2 (lead, na_bridge) + candlestick
//               normalize
//   lookback  = #options
// The registration STRING (not the C symbol) is what R names the routine:
// with useDynLib(.fixes = "C_"), R exposes C_ + this string, matching the
// generated .Call(C_impl_ta_<NAME>, ...).
#define TA_REGISTRATION(NAME, INPUTS, OPTIONS, OUTPUTS, KIND)                  \
  {"impl_ta_" #NAME,                                                           \
   (DL_FUNC) & impl_ta_##NAME,                                                 \
   TA_ARITY(INPUTS, OPTIONS, KIND)},
#define TA_LOOKBACK_REGISTRATION(NAME, OPTIONS)                                \
  {"impl_ta_" #NAME "_lookback",                                               \
   (DL_FUNC) & impl_ta_##NAME##_lookback,                                      \
   TA_LOOKBACK_ARITY(OPTIONS)},

static const R_CallMethodDef CallEntries[] = {
#define TA_INDICATOR(...) TA_REGISTRATION(__VA_ARGS__)
#define TA_LOOKBACK(...) TA_LOOKBACK_REGISTRATION(__VA_ARGS__)
#include "TA-Lib.h"
#undef TA_INDICATOR
#undef TA_LOOKBACK
  {"impl_ta_VOLUME", (DL_FUNC)&impl_ta_VOLUME, 3},
  {"impl_ta_VOLUME_lookback", (DL_FUNC)&impl_ta_VOLUME_lookback, 1},
  {"ta_set_unstable_period", (DL_FUNC)&ta_set_unstable_period, 2},
  {"ta_set_compatibility", (DL_FUNC)&ta_set_compatibility, 1},
  {"set_candle_setting", (DL_FUNC)&set_candle_setting, 4},
  {"reset_candle_setting", (DL_FUNC)&reset_candle_setting, 0},
  {"index_data_frame", (DL_FUNC)&index_data_frame, 2},
  {"index_matrix", (DL_FUNC)&index_matrix, 3},
  {"index_xts", (DL_FUNC)&index_xts, 2},
  {"map_dfr_double", (DL_FUNC)&map_dfr_double, 1},
  {"map_dfr_integer", (DL_FUNC)&map_dfr_integer, 1},
  {"initialize_ta_lib", (DL_FUNC)&initialize_ta_lib, 0},
  {"shutdown_ta_lib", (DL_FUNC)&shutdown_ta_lib, 0},
  {"impl_simple_crossing", (DL_FUNC)&impl_simple_crossing, 4},
  {"leading_na", (DL_FUNC)&leading_na, 1},
  {NULL, NULL, 0}};

// Initialize/Unload {talib}
//
// This section corresponds to zzz.R regarding load()/library()
// and unload() and it will initialize/shutdown TA-Lib when needed
//
//
void R_init_talib(DllInfo *dll) {

  if (TA_Initialize() != TA_SUCCESS) {
    Rf_error("TA_Initialize() failed");
  }

  R_registerRoutines(dll, NULL, CallEntries, NULL, NULL);
  R_useDynamicSymbols(dll, FALSE);
  R_forceSymbols(dll, TRUE);
}

void R_unload_talib(DllInfo *dll) {
  (void)dll;
  TA_Shutdown();
}
