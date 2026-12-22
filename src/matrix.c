// matrix.c
//
// Description:
//  This C-routine converts the <list> returned by the indicators to a
//  <matrix> on the R-side. The <list> holds one <double> or <integer> vector
//  per output, all of the same length, with the index of the input and the
//  lookback as attributes.
//
//  The <matrix> is allocated once and each column is copied once. It is
//  <integer> if every column is <integer> and <double> otherwise; <integer>
//  columns next to <double> columns are converted. The index becomes the
//  rownames, the names of the <list> the colnames and the lookback is carried
//  over. The <TA> classes of the <list> are kept in front of the classes of
//  a <matrix>.
// Author: Serkan Korkmaz
#include "routines.h"
#include <R.h>
#include <Rinternals.h>
#include <string.h>

// copy one column into a <double> destination.
// <integer> columns are converted and NA stays NA
// clang-format off
static void copy_as_double(
  double *restrict destination,
  SEXP column,
  size_t n
)
// clang-format on
{
  if (TYPEOF(column) == REALSXP) {
    memcpy(destination, REAL(column), n * sizeof(double));
    return;
  }

  const int *restrict source = INTEGER(column);
  for (size_t i = 0; i < n; ++i) {
    destination[i] = source[i] == NA_INTEGER ? NA_REAL : (double)source[i];
  }
}

// Map <TA> to <matrix>
// clang-format off
SEXP impl_as_matrix(SEXP x)
// clang-format on
{
  // dimensions: every column has the length of the first
  const R_xlen_t n_col = XLENGTH(x);
  const R_xlen_t n_row = n_col > 0 ? XLENGTH(VECTOR_ELT(x, 0)) : 0;
  const size_t nrow_length = (size_t)n_row;

  // the <matrix> is <integer> only if no column is <double>
  R_xlen_t doubles = 0;
  for (R_xlen_t j = 0; j < n_col; ++j) {
    doubles += TYPEOF(VECTOR_ELT(x, j)) == REALSXP;
  }

  // clang-format off
  SEXP output = PROTECT(
    Rf_allocMatrix(doubles > 0 ? REALSXP : INTSXP, (int)n_row, (int)n_col)
  );
  // clang-format on

  // fill columns
  if (n_row > 0 && doubles > 0) {
    double *output_ptr = REAL(output);

    for (R_xlen_t j = 0; j < n_col; ++j) {
      copy_as_double(
        output_ptr + (size_t)j * nrow_length,
        VECTOR_ELT(x, j),
        nrow_length);
    }

  } else if (n_row > 0) {
    int *output_ptr = INTEGER(output);
    const size_t col_bytes = nrow_length * sizeof(int);

    for (R_xlen_t j = 0; j < n_col; ++j) {
      memcpy(
        output_ptr + (size_t)j * nrow_length,
        INTEGER(VECTOR_ELT(x, j)),
        col_bytes);
    }
  }

  // dimension names: the index (NULL if there is none) and
  // the names of the <list>
  // clang-format off
  SEXP dimnames = PROTECT(
    Rf_allocVector(VECSXP, 2)
  );
  // clang-format on
  SET_VECTOR_ELT(dimnames, 0, Rf_getAttrib(x, Rf_install("index")));
  SET_VECTOR_ELT(dimnames, 1, Rf_getAttrib(x, R_NamesSymbol));
  Rf_setAttrib(output, R_DimNamesSymbol, dimnames);

  // carry the lookback over
  SEXP lookback = Rf_install("lookback");
  Rf_setAttrib(output, lookback, Rf_getAttrib(x, lookback));

  // class: the <TA> classes of the <list> stay in front, its last class
  // ("list") is replaced by the classes of a <matrix>
  SEXP list_class = Rf_getAttrib(x, R_ClassSymbol);
  const R_xlen_t ta_classes = XLENGTH(list_class) - 1;

  // clang-format off
  SEXP class = PROTECT(
    Rf_allocVector(STRSXP, ta_classes + 2)
  );
  // clang-format on
  for (R_xlen_t i = 0; i < ta_classes; ++i) {
    SET_STRING_ELT(class, i, STRING_ELT(list_class, i));
  }
  SET_STRING_ELT(class, ta_classes, Rf_mkChar("matrix"));
  SET_STRING_ELT(class, ta_classes + 1, Rf_mkChar("array"));
  Rf_setAttrib(output, R_ClassSymbol, class);

  UNPROTECT(3);
  return output;
}
