;;; -*- Mode: LISP; Base: 10; Syntax: ANSI-Common-Lisp; Package: ALEXANDRIA+ -*-
;;; Copyright (c) 2022-2024 by Symbolics Pte. Ltd. All rights reserved.
;;; SPDX-License-identifier: MS-PL
(in-package #:alexandria+)
(named-readtables:in-readtable pythonic-string-reader:pythonic-string-syntax)

(define-modify-macro multf (coefficient) *
  """Multiply place by COEFFICIENT.

@param place A place that holds a number.
@param coefficient The number to multiply by.
@return The new value of PLACE.
@examples
  ((let ((x 3))
     (multf x 5)
     x)
   => 15)
  ((let ((x 2.0))
     (multf x 1.5)
     x)
   => 3.0)""")

(defmacro divf-internal (value divisor)
  (if divisor
      `(let ((e-val ,value)
             (e-div ,divisor))
         (if e-div
             (/ e-val e-div)
             (/ 1 e-val)))
      `(/ 1 ,value)))

(define-modify-macro divf (&optional divisor) divf-internal
  """Divide place by DIVISOR.  If DIVISOR is not given, or is NIL,
store the reciprocal of place, (/ 1 place), instead.

@param place A place that holds a number.
@param divisor The number to divide by.
@return The new value of PLACE.
@examples
  ((let ((x 10))
     (divf x 4)
     x)
   => 5/2)
  (:caption "Without a divisor, the reciprocal"
   ((let ((x 4))
      (divf x)
      x)
    => 1/4))""")

