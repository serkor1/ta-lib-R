// which.c
//
// This 'C'-program is inspired by do_which() in src/main/summary.c
// from 'R'-source. The below code has been developed independently
// of the source and handles the input 'x' a bit differently.
//
// Parameters
//  x:          A <logical>-vector of compared values
//  n:          A <integer>-value that determines the number identified indices
//  fromLast:   A <logical>-value that determines the direction of which the
//  output is created.
//
// The funciton outputs a <integer>-vector of size min { count, {n, x.len} }
// where count is the number of TRUE-values.
//
// Author: Serkan Korkmaz
// Disclaimer:
//  This routine is developed with AI-assistance.
#include <Rinternals.h>
#include <math.h>

// Elements examined per step in the fill pass (all TRUE / no TRUE / mixed).
// An enum so the inner loops have a constant trip count; 8 was tuned
// empirically.
enum { block_size = 8 };

// clang-format off
SEXP impl_which(
    SEXP x, 
    SEXP n, 
    SEXP fromLast
)
// clang-format on
{
  // clang-format off
    const int * input_ptr   = LOGICAL(x);
    const int   input_size  = Rf_length(x);
    const int   n_value     = Rf_asInteger(n);
    const int   from_last   = Rf_asLogical(fromLast);
  // clang-format on

  // 'n' determines the number of output
  // indices (size of the output) and it can
  // never be higher than the input_size
  const int iteration_limit = fmin(n_value, input_size);

  // if the iteration_limit is equal to the input_size
  // we iterate over the the full input
  const int full_iteration = (iteration_limit == input_size);

  // pass 1:
  //  determine the number of hits which determines the size of output
  //  returned on the R-side
  // clang-format off
    int true_count = 0;
    if (full_iteration) {
        for (int i = 0; i < input_size; i++) {
            true_count += (input_ptr[i] == 1);
        }
    } else {
        if (from_last) {
            for (int i = input_size - 1; i >= 0 && true_count < iteration_limit; i--)
            {
                true_count += (input_ptr[i] == 1);
            }
        } else {
            for (int i = 0; i < input_size && true_count < iteration_limit; i++)
            {
                true_count += (input_ptr[i] == 1);
            }
        }
    }
  // clang-format on

  // NOTE: The output vector is an <integer>-vector
  //       that has the size of the 'true_count'
  // clang-format off
    SEXP output = Rf_allocVector(
        INTSXP, 
        true_count
    );
    int * output_ptr = INTEGER(output);
    int output_index = 0;
  // clang-format on

  // fromLast with a cap: the last n hits can only be found by walking
  // backwards from the end. The forward code below would find the
  // first n instead, so this case is handled here and returns.
  if (from_last && !full_iteration) {
    for (int i = input_size - 1; output_index < true_count; i--) {
      output_ptr[output_index] = i + 1;
      output_index += (input_ptr[i] == 1);
    }
    return output;
  }

  // forward fill, one block at a time.
  //
  // the loop continues while:
  //   - a whole block of input remains    (i + block_size <= input_size)
  //   - a whole block of output is free   (output_index + block_size <=
  //   true_count)
  // the second condition is what makes the unconditional writes in
  // the mixed branch safe: a block can never write past the output.
  int i = 0;
  for (;
       i + block_size <= input_size && output_index + block_size <= true_count;
       i += block_size) {

    // number of TRUEs in this block
    int block_count = 0;
    for (int j = 0; j < block_size; j++) {
      block_count += (input_ptr[i + j] == 1);
    }

    if (block_count == block_size) {
      // all TRUE: the indices are consecutive, so write them
      // as a plain sequence and advance by a whole block
      for (int j = 0; j < block_size; j++) {
        output_ptr[output_index + j] = i + 1 + j;
        output_index += block_size;
      }
    } else if (block_count != 0) {
      // mixed: branch-free fill. Always write the candidate
      // index, but only advance when the element is TRUE; a
      // miss is overwritten by the next write.
      for (int j = 0; j < block_size; j++) {
        output_ptr[output_index] = i + 1 + j;
        output_index += (input_ptr[i + j] == 1);
      }
    }
    // no TRUE: nothing to write, move on to the next block
  }

  // remainder: whatever the block loop could not take, i.e. the
  // tail of the input and the last few hits when fewer than
  // block_size output slots are left. Same branch-free fill, but
  // it stops exactly at true_count, so it never writes past the
  // output.
  for (; output_index < true_count; i++) {
    output_ptr[output_index] = i + 1;
    output_index += (input_ptr[i] == 1);
  }

  // fromLast with no limit: the indices above are ascending, so
  // reverse the output in place. The capped fromLast case never
  // gets here; it returned earlier.
  if (from_last) {
    for (int left = 0, right = true_count - 1; left < right; left++, right--) {
      // clang-format off
            const int swap_value = output_ptr[left];
            output_ptr[left]     = output_ptr[right];
            output_ptr[right]    = swap_value;
      // clang-format on
    }
  }

  return output;
}