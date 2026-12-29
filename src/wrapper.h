// wrapper.h
//
// Description:
//  Every line in the generated TA-Lib.h describes one TA-Lib function, and
//  the X-macros in this file turn each description into an R-callable C
//  function. A line looks like this:
//
//    TA_INDICATOR(
//      BBANDS,                                         NAME
//      TA_INPUT(inReal),                               INPUTS
//      TA_OPTIONS(OPTIONAL_INTEGER(optInTimePeriod),   OPTIONS
//                 OPTIONAL_DOUBLE(optInNbDevUp), ...),
//      TA_OUTPUT(                                      OUTPUTS
//        OUTPUT_DOUBLE(outRealUpperBand, UpperBand),
//        OUTPUT_DOUBLE(outRealMiddleBand, MiddleBand), ...),
//      NOT_CANDLESTICK)                                KIND
//
//  init.c defines TA_INDICATOR as TA_WRAPPER (near the end of this file),
//  which expands the line to
//
//    SEXP impl_ta_BBANDS(SEXP s_inReal, SEXP s_optInTimePeriod, ...,
//                        SEXP s_lead, SEXP s_na_bridge) { ... }
//
//  The macro parameters are named the same everywhere:
//
//    NAME      TA-Lib function name without the TA_ prefix (BBANDS)
//    INPUTS    (inHigh, inLow, ...)  the input series
//    OPTIONS   ((C type, reader, name), ...)  the optional parameters,
//              possibly empty: ()
//    OUTPUTS   ((C type, R type, accessor, C name, R name), ...)  the
//              outputs; each has its own type
//    KIND      CANDLESTICK or NOT_CANDLESTICK
//
//  INPUTS, OPTIONS and OUTPUTS are parenthesised groups, which is what
//  TA_APPLY and the TA_JOIN family (preprocessor.h) take. TA_COUNT_ARGUMENTS
//  and TA_HEAD are written in front of a group instead (TA_HEAD INPUTS), so
//  that the parentheses of the group become those of the call.
//
//  Naming convention for the per-element workers:
//
//    *_PARAMETER   one parameter in a function signature
//    *_ARGUMENT    one argument in a function call
//
//  No worker carries a comma: the commas of a list come from TA_JOIN,
//  TA_JOIN_COMMA or TA_JOIN_OR_VOID.
#ifndef WRAPPER_H
#define WRAPPER_H

#include "MAType.h"
#include "NA-handling.h"
#include "Rinternals.h"
#include "attributes.h"
#include "normalize.h"
#include "preprocessor.h"
#include "shift.h"
#include "utils.h"
#include <limits.h>

// Vocabulary of TA-Lib.h
//
//    The grouping macros only wrap their content in parentheses.
// clang-format off
#define TA_INPUT(...)       (__VA_ARGS__)
#define TA_OPTIONS(...)     (__VA_ARGS__)
#define TA_OUTPUT(...)      (__VA_ARGS__)
// clang-format on

//    Each option becomes a (C type, SEXP reader, name) tuple.
//    NOTE: MATypes are passed from R as normalized codes and are
//          mapped to their TA_MAType in MAType.h
// clang-format off
#define OPTIONAL_INTEGER(name)  (int, Rf_asInteger, name)
#define OPTIONAL_DOUBLE(name)   (double, Rf_asReal, name)
#define OPTIONAL_MATYPE(name)   (TA_MAType, as_TA_MAType, name)
// clang-format on

//    Each output becomes a (C type, R type, accessor, C name, R name) tuple:
//    the element type of its vector in C and in R, the accessor to the data
//    of the vector, TA-Lib's name of the output and its name in the list
//    returned to R.
// clang-format off
#define OUTPUT_DOUBLE(c_name, r_name)   (double, REALSXP, REAL, c_name, r_name)
#define OUTPUT_INTEGER(c_name, r_name)  (int, INTSXP, INTEGER, c_name, r_name)
// clang-format on

// Inputs
//
//    Workers applied to each input name: the list workers (*_PARAMETER,
//    *_ARGUMENT) via the TA_JOIN family, the statement workers via TA_APPLY.
//    The input arrives as SEXP s_<name> and is coerced to the local
//    const double *<name>.
#define TA_INPUT_COUNT(INPUTS) (TA_COUNT_ARGUMENTS INPUTS)

#define TA_INPUT_PARAMETER(name) SEXP s_##name
#define TA_INPUT_ARGUMENT(name) name

//    length of the series, taken from the first input
#define TA_SERIES_LENGTH(INPUTS) XLENGTH(TA_CAT(s_, TA_HEAD INPUTS))

#define TA_INPUT_COERCE(name)                                                  \
  const double *name = ta_real(s_##name, ta_length, &protection_counter, #name);

//    na.bridge path: gather the input into its dense column and repoint the
//    local pointer at it, so the TA-Lib call sees the dense series.
#define TA_INPUT_COMPACT(name)                                                 \
  name = compact_array(                                                        \
    ta_dense + ta_dense_column * ta_calc_length,                               \
    name,                                                                      \
    ta_mask,                                                                   \
    ta_length);                                                                \
  ta_dense_column++;

//    regular path: advance the pointer past the caller-declared leading-NA
//    rows.
#define TA_INPUT_SKIP_LEAD(name) name += ta_lead;

// Options
//
//    Workers applied to each (type, reader, name) tuple. Each worker unpacks
//    the tuple by handing it to its trailing-underscore twin.
//    The option arrives as SEXP s_<name> and is read into the local <name>.
//    The indicator and its lookback function share these workers.
#define TA_OPTION_COUNT(OPTIONS) (TA_COUNT_ARGUMENTS OPTIONS)

#define TA_OPTION_PARAMETER(option) TA_OPTION_PARAMETER_ option
#define TA_OPTION_PARAMETER_(type, reader, name) SEXP s_##name
#define TA_OPTION_ARGUMENT(option) TA_OPTION_ARGUMENT_ option
#define TA_OPTION_ARGUMENT_(type, reader, name) name
#define TA_OPTION_READ(option) TA_OPTION_READ_ option
#define TA_OPTION_READ_(type, reader, name) type name = reader(s_##name);

// Outputs
//
//    Workers applied to each (C type, R type, accessor, C name, R name)
//    tuple.
//    The output is a named <list> with one vector per TA-Lib output; the
//    enclosing function holds the list in `out`. The outputs of an indicator
//    do not have to share a type (TA_SUPERTREND returns a double and an
//    integer vector), so each output is allocated with its own type and gets
//    a local, typed pointer <C name> to the data of its vector.
//    NOTE: VECSXP is a vector on steroids which accepts all types
#define TA_OUTPUT_COUNT(OUTPUTS) (TA_COUNT_ARGUMENTS OUTPUTS)

//    allocate the vector as the next element of the list and point
//    <C name> at its data
#define TA_OUTPUT_ALLOCATE(output) TA_OUTPUT_ALLOCATE_ output
#define TA_OUTPUT_ALLOCATE_(c_type, r_type, accessor, c_name, r_name)          \
  SET_VECTOR_ELT(out, ta_output_column, Rf_allocVector(r_type, ta_length));    \
  c_type *c_name = accessor(VECTOR_ELT(out, ta_output_column));                \
  ta_output_column++;

//    <C name> as an argument of the TA-Lib call
#define TA_OUTPUT_ARGUMENT(output) TA_OUTPUT_ARGUMENT_ output
#define TA_OUTPUT_ARGUMENT_(c_type, r_type, accessor, c_name, r_name) c_name

//    regular path: TA-Lib writes its nbElement values at the START of each
//    vector. Shift them to where they belong (begIdx plus the stripped lead
//    rows) and fill the rest with NA. With nbElement == 0 the shift is a pure
//    NA fill of the vector.
#define TA_OUTPUT_SHIFT(output) TA_OUTPUT_SHIFT_ output
#define TA_OUTPUT_SHIFT_(c_type, r_type, accessor, c_name, r_name)             \
  shift_array(c_name, ta_length, begIdx + ta_lead, nbElement);

//    na.bridge path: expand each dense vector back to full length, with NA
//    in the dropped rows and the lookback slots.
#define TA_OUTPUT_SCATTER(output) TA_OUTPUT_SCATTER_ output
#define TA_OUTPUT_SCATTER_(c_type, r_type, accessor, c_name, r_name)           \
  scatter_array(c_name, ta_length, ta_mask, ta_calc_length, begIdx, nbElement);

//    names of the list. Every indicator returns a named list (single output
//    included)
#define TA_OUTPUT_QUOTE(output) TA_OUTPUT_QUOTE_ output
#define TA_OUTPUT_QUOTE_(c_type, r_type, accessor, c_name, r_name) #r_name
#define TA_OUTPUT_SET_NAMES(OUTPUTS)                                           \
  {                                                                            \
    static const char *ta_column_names[] = {                                   \
      TA_JOIN(TA_OUTPUT_QUOTE, OUTPUTS)};                                      \
    SEXP ta_names = PROTECT(Rf_allocVector(STRSXP, TA_OUTPUT_COUNT(OUTPUTS))); \
    for (int ta_column = 0; ta_column < TA_OUTPUT_COUNT(OUTPUTS);              \
         ta_column++) {                                                        \
      SET_STRING_ELT(                                                          \
        ta_names,                                                              \
        ta_column,                                                             \
        Rf_mkChar(ta_column_names[ta_column]));                                \
    }                                                                          \
    Rf_setAttrib(out, R_NamesSymbol, ta_names);                                \
    UNPROTECT(1);                                                              \
  }

// Candlestick normalization
//
//    Only CANDLESTICK indicators carry the extra SEXP s_normalize argument.
//    Each macro below exists once per KIND and is selected with
//    TA_CAT(<macro>_, KIND); the NOT_CANDLESTICK variants expand to nothing
//    (the arity to 0).
//
//    TA_NORMALIZE_PARAMETER appends s_normalize to the signature,
//    TA_NORMALIZE_ARITY adds it to the registered .Call() arity and
//    TA_NORMALIZE_OUTPUT coerces each finished integer column to double and
//    divides it by 100 (the list keeps its attributes, NA stays NA), so the
//    +/-80 weak signals survive as +/-0.8. Without normalization the output
//    stays integer.
#define TA_NORMALIZE_PARAMETER_CANDLESTICK , SEXP s_normalize
#define TA_NORMALIZE_PARAMETER_NOT_CANDLESTICK

#define TA_NORMALIZE_ARITY_CANDLESTICK 1
#define TA_NORMALIZE_ARITY_NOT_CANDLESTICK 0

#define TA_NORMALIZE_OUTPUT_CANDLESTICK                                        \
  if (Rf_asLogical(s_normalize) == TRUE) {                                     \
    for (R_xlen_t ta_column = 0; ta_column < XLENGTH(out); ta_column++) {      \
      SEXP ta_normalized =                                                     \
        PROTECT(Rf_coerceVector(VECTOR_ELT(out, ta_column), REALSXP));         \
      normalize(REAL(ta_normalized), (int)ta_length, 100, 0);                  \
      SET_VECTOR_ELT(out, ta_column, ta_normalized);                           \
      UNPROTECT(1);                                                            \
    }                                                                          \
  }
#define TA_NORMALIZE_OUTPUT_NOT_CANDLESTICK

// Classes
//
//    The S3 class of the returned list is a parenthesised group of names. It
//    exists once per KIND and is selected with TA_CAT(TA_CLASS_, KIND).
//    Candlesticks carry TA_CDL in front of the classes every indicator has.
#define TA_CLASS_CANDLESTICK ("TA_CDL", "TA", "list")
#define TA_CLASS_NOT_CANDLESTICK ("TA", "list")

//    TA_CLASS_SET_NAME is the worker applied to each name and writes it to
//    the next element of ta_class, so TA_CLASS_SET expands to one statement
//    per name.
#define TA_CLASS_SET_NAME(name)                                                \
  SET_STRING_ELT(ta_class, ta_class_position++, Rf_mkChar(name));
#define TA_CLASS_SET(CLASSES)                                                  \
  {                                                                            \
    SEXP ta_class =                                                            \
      PROTECT(Rf_allocVector(STRSXP, TA_COUNT_ARGUMENTS CLASSES));             \
    int ta_class_position = 0;                                                 \
    TA_APPLY(TA_CLASS_SET_NAME, CLASSES)                                       \
    Rf_setAttrib(out, R_ClassSymbol, ta_class);                                \
    UNPROTECT(1);                                                              \
  }

// Signatures and .Call() arity
//
//    Shared by the definitions below and by the forward declarations and
//    the registration table in init.c, so a declaration always matches its
//    definition.
//    NOTE: the arity is not derived from the signature. The 2 in TA_ARITY
//          stands for s_lead and s_na_bridge and has to be kept in step by
//          hand - with a wrong number the package still compiles.
//
//    indicator: one SEXP per input, one SEXP per option, s_lead,
//               s_na_bridge and, for candlesticks, s_normalize
// clang-format off
#define TA_SIGNATURE(NAME, INPUTS, OPTIONS, KIND)                              \
  SEXP impl_ta_##NAME(                                                         \
    TA_JOIN_COMMA(TA_INPUT_PARAMETER, INPUTS)                                  \
    TA_JOIN_COMMA(TA_OPTION_PARAMETER, OPTIONS)                                \
    SEXP s_lead,                                                               \
    SEXP s_na_bridge                                                           \
    TA_CAT(TA_NORMALIZE_PARAMETER_, KIND)                                      \
  )
// clang-format on
#define TA_ARITY(INPUTS, OPTIONS, KIND)                                        \
  TA_INPUT_COUNT(INPUTS) + TA_OPTION_COUNT(OPTIONS) + 2 +                      \
    TA_CAT(TA_NORMALIZE_ARITY_, KIND)

//    lookback: one SEXP per option, or (void) when the indicator takes no
//              options (keeps -Wstrict-prototypes happy)
#define TA_LOOKBACK_SIGNATURE(NAME, OPTIONS)                                   \
  SEXP impl_ta_##NAME##_lookback(TA_JOIN_OR_VOID(TA_OPTION_PARAMETER, OPTIONS))
#define TA_LOOKBACK_ARITY(OPTIONS) TA_OPTION_COUNT(OPTIONS)

// TA-Lib <indicator> wrapper
//
// Description
//    This is the X-macro that writes the actual
//    underlying C-code that ports TA-Lib to R.
//    Before the migrating to X-Macros the code below
//    were autogenerated via BASH which produced the ta_<indicator>.c files
//
//    Local variables of the generated function. The workers above are
//    expanded inside this function and use these names directly, so a
//    rename here has to be repeated there:
//
//      protection_counter   number of PROTECT()s to undo at the end
//      ta_length            number of rows in the input (and the output)
//      ta_calc_length       number of rows handed to TA-Lib
//      ta_lead              number of leading-NA rows to skip: declared by
//                           the caller, or counted from ta_mask when
//                           na.bridge falls back to the regular path
//      ta_na_bridge         1 if the function takes the na.bridge path
//      ta_mask              na.bridge only: which rows are present (non-NA)
//      begIdx               TA-Lib: index of the first value, counted in
//                           the rows handed to TA-Lib
//      nbElement            TA-Lib: number of values written
//      out                  the returned list
//
//    There are two paths through the function:
//
//      regular     skip ta_lead rows, calculate, shift the values back
//                  (TA_INPUT_SKIP_LEAD -> TA_OUTPUT_SHIFT)
//      na.bridge   drop NA rows, calculate on the dense series, scatter the
//                  values back (TA_INPUT_COMPACT -> TA_OUTPUT_SCATTER)
//
//    na.bridge always scans the inputs for NA rows (build_presence_mask),
//    but only takes its own path when there is a gap to bridge, i.e. an NA
//    row after the first present row. Without one the dropped rows are
//    purely leading (or there are none), which is what the regular path
//    handles without copying the inputs: ta_lead is set to the number of
//    dropped rows, ta_na_bridge is cleared and the function continues on the
//    regular path. The result is the same on both paths.
//
//    Editing and debugging:
//
//      Comments inside the macro have to be /* ... */. A // comment swallows
//      the line continuation and with it the rest of the macro.
//
//      A mistake in the macro is reported once per line of TA-Lib.h, always
//      at the same line of this file (GCC: -fmax-errors=1 shows it once).
//
//      The generated functions have no source lines of their own: debuggers
//      and sanitizers attribute all of impl_ta_<NAME> to its one line in
//      TA-Lib.h. To read the generated code, expand it from src/ into a file
//      outside of src/:
//
//        cc -E -P $(R CMD config --cppflags) -I<TA-Lib headers> init.c |
//          clang-format > /tmp/init.expanded.c
// clang-format off
#define TA_WRAPPER(NAME, INPUTS, OPTIONS, OUTPUTS, KIND)                        \
  TA_SIGNATURE(NAME, INPUTS, OPTIONS, KIND) {                                   \
    int protection_counter = 0;                                                 \
                                                                                \
    /* read the arguments */                                                    \
    R_xlen_t ta_length = TA_SERIES_LENGTH(INPUTS);                              \
    if (ta_length > INT_MAX) {                                                  \
      Rf_error("TA_" #NAME ": series length exceeds INT_MAX");                  \
    }                                                                           \
                                                                                \
    TA_APPLY(TA_INPUT_COERCE, INPUTS)                                           \
    TA_APPLY(TA_OPTION_READ, OPTIONS)                                           \
                                                                                \
    /* an empty series has nothing to bridge */                                 \
    int ta_na_bridge = (Rf_asLogical(s_na_bridge) == TRUE) && ta_length > 0;    \
                                                                                \
    /* leading-NA rows, clamped to [0, ta_length] */                            \
    int ta_lead = Rf_asInteger(s_lead);                                         \
    if (ta_lead < 0) {                                                          \
      ta_lead = 0;                                                              \
    } else if ((R_xlen_t) ta_lead > ta_length) {                                \
      ta_lead = (int) ta_length;                                                \
    }                                                                           \
                                                                                \
    /* decide which rows TA-Lib gets to see */                                  \
    R_xlen_t ta_calc_length = ta_length;                                        \
    unsigned char *ta_mask = NULL;                                              \
    if (ta_na_bridge) {                                                         \
      /* na.bridge: find the NA rows */                                         \
      const double *ta_inputs[] = {TA_JOIN(TA_INPUT_ARGUMENT, INPUTS)};         \
                                                                                \
      ta_calc_length = build_presence_mask(                                     \
        ta_inputs,                                                              \
        TA_INPUT_COUNT(INPUTS),                                                 \
        ta_length,                                                              \
        &ta_mask                                                                \
      );                                                                        \
                                                                                \
      if (mask_leading_only(ta_mask, ta_length)) {                              \
        /* no gap to bridge: the NA rows are purely leading (or there are */    \
        /* none), so continue on the regular path */                            \
        ta_lead = (int) (ta_length - ta_calc_length);                           \
        ta_na_bridge = 0;                                                       \
      } else {                                                                  \
        /* drop the NA rows */                                                  \
        double *ta_dense = dense_array(                                         \
          ta_calc_length,                                                       \
          TA_INPUT_COUNT(INPUTS)                                                \
        );                                                                      \
                                                                                \
        int ta_dense_column = 0;                                                \
                                                                                \
        TA_APPLY(TA_INPUT_COMPACT, INPUTS)                                      \
      }                                                                         \
    }                                                                           \
                                                                                \
    if (!ta_na_bridge && ta_length > 0) {                                       \
      /* regular: skip the leading-NA rows */                                   \
      TA_APPLY(TA_INPUT_SKIP_LEAD, INPUTS)                                      \
      ta_calc_length = ta_length - ta_lead;                                     \
    }                                                                           \
                                                                                \
    /* allocate the output */                                                   \
    SEXP out = PROTECT(Rf_allocVector(VECSXP, TA_OUTPUT_COUNT(OUTPUTS)));       \
    protection_counter++;                                                       \
    int ta_output_column = 0;                                                   \
    TA_APPLY(TA_OUTPUT_ALLOCATE, OUTPUTS)                                       \
                                                                                \
    /* calculate */                                                             \
    int begIdx = 0, nbElement = 0;                                              \
    if (ta_calc_length > 0) {                                                   \
      TA_RetCode return_code = TA_##NAME(                                       \
        0,                                                                      \
        (int) ta_calc_length - 1,                                               \
        TA_JOIN_COMMA(TA_INPUT_ARGUMENT, INPUTS)                                \
        TA_JOIN_COMMA(TA_OPTION_ARGUMENT, OPTIONS)                              \
        &begIdx,                                                                \
        &nbElement,                                                             \
        TA_JOIN(TA_OUTPUT_ARGUMENT, OUTPUTS)                                    \
      );                                                                        \
                                                                                \
      ta_check(return_code, "TA_" #NAME);                                       \
    }                                                                           \
                                                                                \
    /* move the values to their rows, NA everywhere else */                     \
    if (ta_na_bridge) {                                                         \
      TA_APPLY(TA_OUTPUT_SCATTER, OUTPUTS)                                      \
    } else {                                                                    \
      TA_APPLY(TA_OUTPUT_SHIFT, OUTPUTS)                                        \
    }                                                                           \
                                                                                \
    /* names, attributes and class */                                           \
    TA_OUTPUT_SET_NAMES(OUTPUTS)                                                \
                                                                                \
    /* lookback: cumulative count of leading rows TA-Lib did not compute; */    \
    /* not on the bridge path, where NA rows sit between the values */          \
    if (!ta_na_bridge) {                                                        \
      set_attribute(                                                            \
        out,                                                                    \
        LOOKBACK,                                                               \
        Rf_ScalarInteger((int) ta_length - nbElement),                          \
        &protection_counter                                                     \
      );                                                                        \
    }                                                                           \
                                                                                \
    /* Attach classes to output so its easier to work with downstream */        \
    TA_CLASS_SET(TA_CAT(TA_CLASS_, KIND))                                       \
                                                                                \
    /* candlesticks only: optional normalization */                             \
    TA_CAT(TA_NORMALIZE_OUTPUT_, KIND)                                          \
                                                                                \
    UNPROTECT(protection_counter);                                              \
    return out;                                                                 \
  }
// clang-format on

// TA_<NAME>_Lookback wrapper
//
//    Driven by the TA_LOOKBACK(NAME, TA_OPTIONS(...)) lines in TA-Lib.h. The
//    R-callable impl_ta_<NAME>_lookback(<options>) reads the options from
//    their SEXPs, calls TA_<NAME>_Lookback(), and returns the raw lookback -
//    the value the indicator output's lookback attribute carries on a
//    chain-free, NA-free input. No data is involved, but the result depends
//    on TA-Lib's global settings (the unstable period) as well as on the
//    options.
// clang-format off
#define TA_LOOKBACK_WRAPPER(NAME, OPTIONS)                                     \
  TA_LOOKBACK_SIGNATURE(NAME, OPTIONS) {                                       \
    TA_APPLY(TA_OPTION_READ, OPTIONS)                                          \
    return Rf_ScalarInteger(                                                   \
      TA_##NAME##_Lookback(TA_JOIN(TA_OPTION_ARGUMENT, OPTIONS))               \
    );                                                                         \
  }
// clang-format on

#endif /* WRAPPER_H */
