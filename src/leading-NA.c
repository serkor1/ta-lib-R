/* Leading <NA> values
 *  An indidcator will always return <NA> values corresponding
 *  to their lookback; a naïve approach is to use the lookback-attribute
 *  which is then used to skip the values in the subsequent call.
 *  This approach is not feasible in cases this attribute gets lost
 *  or tampered with.
 *
 *  These C routines count leading <NA> values in vectors, <data.frame> and
 *  <matrix> objects without copying or allocating anything:
 */
#include "leading-NA.h"
#include "R_ext/Arith.h"
#include "Rinternals.h"

// clang-format off
static R_xlen_t count_leading_na(
  SEXP x,
  const R_xlen_t offset,
  const R_xlen_t n
)
// clang-format on
{
  R_xlen_t missing_count = 0;

  switch (TYPEOF(x)) {
  case REALSXP: {
    const double *x_ptr = REAL_RO(x) + offset;
    while (missing_count < n && ISNAN(x_ptr[missing_count])) {
      missing_count++;
    }
    break;
  }
  case INTSXP: {
    const int *x_ptr =
      (TYPEOF(x) == INTSXP ? INTEGER_RO(x) : LOGICAL_RO(x)) + offset;
    while (missing_count < n && x_ptr[missing_count] == NA_INTEGER) {
      missing_count++;
    }
    break;
  }
  default:
    // non-numeric columns carry no
    // indicator-produced <NA> values
    // TODO: Consider whether this should
    //       throw a warning or error instead.
    break;
  }

  return missing_count;
}

// clang-format off
SEXP leading_na(
  SEXP x
)
// clang-format on
{
  // the final count is the
  // highest count of leading
  // <NA> values
  R_xlen_t highest_count = 0;

  // special case: <data.frame>
  // which covers all indicators that
  // is passed through series(); ie. non-numeric
  // methods
  if (TYPEOF(x) == VECSXP) {

    const R_xlen_t n_cols = XLENGTH(x);

    for (R_xlen_t j = 0; j < n_cols; j++) {
      SEXP column = VECTOR_ELT(x, j);
      // clang-format off
      const R_xlen_t count = count_leading_na(
        column, 
        0, 
        XLENGTH(column)
      );
      // clang-format on
      if (count > highest_count) {
        highest_count = count;
      }
    }

    return Rf_ScalarInteger((int)highest_count);
  }

  // <vector> and <matrix> are both
  // contigious in memory; so they can be
  // treated the same way; but with an offset
  const int is_matrix = Rf_isMatrix(x);

  // extract the dimensions of x
  // and offset by n_cols
  const R_xlen_t n_rows = is_matrix ? Rf_nrows(x) : XLENGTH(x);
  const R_xlen_t n_cols = is_matrix ? Rf_ncols(x) : 1;

  for (R_xlen_t j = 0; j < n_cols && highest_count < n_rows; j++) {

    // clang-format off
    const R_xlen_t count = count_leading_na(
      x, 
      j * n_rows, 
      n_rows
    );
    // clang-format on

    if (count > highest_count) {
      highest_count = count;
    }
  }

  return Rf_ScalarInteger((int)highest_count);
}
