// preprocessor.h
//
// Generic preprocessor metaprogramming primitives
// (token paste, arg count, list map/join) used to
// drive the TA_WRAPPER X-macros.
#ifndef PREPROCESSOR_H
#define PREPROCESSOR_H

// Token pasting with argument pre-expansion.
#define TA_CAT(a, b) TA_CAT_(a, b)
#define TA_CAT_(a, b) a##b

// Strip parenthesis from an expression -
// can be used as follows: TA_STRIP_PARENTHESIS (a,b) -> a, b
#define TA_STRIP_PARENTHESIS(...) __VA_ARGS__

// HEAD, used via juxtaposition against a parenthesised group to pull the
// first element: TA_HEAD (a,b,c) -> a ; TA_HEAD (a) -> a
#define TA_HEAD(a, ...) a

// Count the number of arguments given
// an expression - can be used as follows:
// #define FOO(SOME_MACRO_VALUE_) (TA_COUNT_ARGUMENTS SOME_MACRO_VALUE_)
//
// NOTE: counts 0 to 11 arguments. With 12 to 15 the result is the undefined
//       name TA_TOO_MANY_ELEMENTS, so the compiler stops with that name in
//       its message. To raise the limit to 12: put 12 in front of 11 below,
//       add the placeholder _16 to TA_COUNT_ARGUMENTS_ and add TA_APPLY_12
//       and TA_JOIN_12.
#define TA_COUNT_ARGUMENTS(...)                                                \
  TA_COUNT_ARGUMENTS_(                                                         \
    0 __VA_OPT__(, ) __VA_ARGS__,                                              \
    TA_TOO_MANY_ELEMENTS,                                                      \
    TA_TOO_MANY_ELEMENTS,                                                      \
    TA_TOO_MANY_ELEMENTS,                                                      \
    TA_TOO_MANY_ELEMENTS,                                                      \
    11,                                                                        \
    10,                                                                        \
    9,                                                                         \
    8,                                                                         \
    7,                                                                         \
    6,                                                                         \
    5,                                                                         \
    4,                                                                         \
    3,                                                                         \
    2,                                                                         \
    1,                                                                         \
    0)
#define TA_COUNT_ARGUMENTS_(                                                   \
  _0,                                                                          \
  _1,                                                                          \
  _2,                                                                          \
  _3,                                                                          \
  _4,                                                                          \
  _5,                                                                          \
  _6,                                                                          \
  _7,                                                                          \
  _8,                                                                          \
  _9,                                                                          \
  _10,                                                                         \
  _11,                                                                         \
  _12,                                                                         \
  _13,                                                                         \
  _14,                                                                         \
  _15,                                                                         \
  N,                                                                           \
  ...)                                                                         \
  N

// Apply worker m(x) to each element of a PARENTHESISED group (0..11 elements),
// results space-separated. The indirection (TA_APPLY_DISPATCH) lets
// TA_COUNT_ARGUMENTS and TA_STRIP_PARENTHESIS of the group expand - revealing
// the element commas - before the TA_APPLY_<n> dispatcher enumerates them.
#define TA_APPLY(m, group)                                                     \
  TA_APPLY_DISPATCH(m, TA_COUNT_ARGUMENTS group, TA_STRIP_PARENTHESIS group)
#define TA_APPLY_DISPATCH(m, n, ...) TA_CAT(TA_APPLY_, n)(m, __VA_ARGS__)
#define TA_APPLY_0(m, ...)
#define TA_APPLY_1(m, a) m(a)
#define TA_APPLY_2(m, a, ...) m(a) TA_APPLY_1(m, __VA_ARGS__)
#define TA_APPLY_3(m, a, ...) m(a) TA_APPLY_2(m, __VA_ARGS__)
#define TA_APPLY_4(m, a, ...) m(a) TA_APPLY_3(m, __VA_ARGS__)
#define TA_APPLY_5(m, a, ...) m(a) TA_APPLY_4(m, __VA_ARGS__)
#define TA_APPLY_6(m, a, ...) m(a) TA_APPLY_5(m, __VA_ARGS__)
#define TA_APPLY_7(m, a, ...) m(a) TA_APPLY_6(m, __VA_ARGS__)
#define TA_APPLY_8(m, a, ...) m(a) TA_APPLY_7(m, __VA_ARGS__)
#define TA_APPLY_9(m, a, ...) m(a) TA_APPLY_8(m, __VA_ARGS__)
#define TA_APPLY_10(m, a, ...) m(a) TA_APPLY_9(m, __VA_ARGS__)
#define TA_APPLY_11(m, a, ...) m(a) TA_APPLY_10(m, __VA_ARGS__)

// Like TA_APPLY, but the worker results are separated by commas (not
// juxtaposed) and there is no trailing comma - i.e. a valid parameter- or
// argument list. An empty group expands to nothing -
// can be used as follows: TA_JOIN(m, (a, b)) -> m(a), m(b) ; TA_JOIN(m, ()) ->
#define TA_JOIN(m, group)                                                      \
  TA_JOIN_DISPATCH(m, TA_COUNT_ARGUMENTS group, TA_STRIP_PARENTHESIS group)
#define TA_JOIN_DISPATCH(m, n, ...) TA_CAT(TA_JOIN_, n)(m, __VA_ARGS__)
#define TA_JOIN_0(m, ...)
#define TA_JOIN_1(m, a) m(a)
#define TA_JOIN_2(m, a, ...) m(a), TA_JOIN_1(m, __VA_ARGS__)
#define TA_JOIN_3(m, a, ...) m(a), TA_JOIN_2(m, __VA_ARGS__)
#define TA_JOIN_4(m, a, ...) m(a), TA_JOIN_3(m, __VA_ARGS__)
#define TA_JOIN_5(m, a, ...) m(a), TA_JOIN_4(m, __VA_ARGS__)
#define TA_JOIN_6(m, a, ...) m(a), TA_JOIN_5(m, __VA_ARGS__)
#define TA_JOIN_7(m, a, ...) m(a), TA_JOIN_6(m, __VA_ARGS__)
#define TA_JOIN_8(m, a, ...) m(a), TA_JOIN_7(m, __VA_ARGS__)
#define TA_JOIN_9(m, a, ...) m(a), TA_JOIN_8(m, __VA_ARGS__)
#define TA_JOIN_10(m, a, ...) m(a), TA_JOIN_9(m, __VA_ARGS__)
#define TA_JOIN_11(m, a, ...) m(a), TA_JOIN_10(m, __VA_ARGS__)

// Like TA_JOIN, but with a comma after the last result too - for a list
// that is followed by more parameters or arguments. An empty group still
// expands to nothing, so the list that follows needs no special case -
// can be used as follows:
// TA_JOIN_COMMA(m, (a, b)) -> m(a), m(b), ; TA_JOIN_COMMA(m, ()) ->
#define TA_JOIN_COMMA(m, group) TA_JOIN(m, group) TA_COMMA_IF_NOT_EMPTY group
#define TA_COMMA_IF_NOT_EMPTY(...) __VA_OPT__(, )

// Like TA_JOIN, but an empty group expands to void - for the parameter list
// of a function, which has to say (void) when there are no parameters -
// can be used as follows:
// TA_JOIN_OR_VOID(m, (a, b)) -> m(a), m(b) ; TA_JOIN_OR_VOID(m, ()) -> void
//
// NOTE: TA_HEAD returns its first argument. That is void for an empty
//       group; otherwise a comma is put in front of void, which leaves
//       the first argument empty.
#define TA_JOIN_OR_VOID(m, group) TA_JOIN(m, group) TA_VOID_IF_EMPTY group
#define TA_VOID_IF_EMPTY(...) TA_HEAD(__VA_OPT__(, ) void)

#endif /* PREPROCESSOR_H */
