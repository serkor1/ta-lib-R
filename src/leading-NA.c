/* Leading <NA> values
 *  An indidcator will always return <NA> values corresponding
 *  to their lookback; a naïve approach is to use the lookback-attribute
 *  which is then used to skip the values in the subsequent call.
 *  This approach is not feasible in cases this attribute gets lost
 *  or tampered with.
 *
 *  This C routine will count leading <NA> values in vectors, <data.frame> and
 *  <matrix> objects. For <data.frame> and <matrix> the main assumption is that
 *  the number of <NA> values are uniform across columns.
 *
 */
#include "R_ext/Arith.h"
#include "Rinternals.h"
// clang-format off
SEXP leading_na(
  SEXP x
)
// clang-format on
{
  // special case: <data.frame>
  // which covers all indicators that
  // is passed through series(); ie. non-numeric
  // methods
  if (TYPEOF(x) == VECSXP) {
    x = VECTOR_ELT(x, 0);
  }

  const R_xlen_t x_length = XLENGTH(x);
  R_xlen_t missing_count = 0;

  // count until the first value
  // that is not missing
  switch (TYPEOF(x)) {
  case REALSXP: {
    const double *x_ptr = REAL_RO(x);
    while (missing_count < x_length && ISNAN(x_ptr[missing_count])) {
      missing_count++;
    }
    break;
  }
  case INTSXP: {
    const int *x_ptr = INTEGER_RO(x);
    while (missing_count < x_length && x_ptr[missing_count] == NA_INTEGER) {
      missing_count++;
    }
  } break;
  }

  return Rf_ScalarInteger((int)missing_count);
}