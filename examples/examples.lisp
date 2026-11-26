;;; -*- Mode: LISP; Base: 10; Syntax: ANSI-Common-Lisp; Package: ALEXANDRIA+/EXAMPLES -*-
;;; Copyright (c) 2026 Symbolics Pte. Ltd. All rights reserved.
;;; SPDX-License-identifier: MS-PL

;;; Examples for the reference documentation, written with cl-doc:examples.
;;; They live in their own system so that ALEXANDRIA+ does not depend on cl-doc-core.

(defpackage #:alexandria+/examples
  (:use :cl :alexandria+))

(in-package #:alexandria+/examples)

(cl-doc:examples set-difference*
  (:caption "Lists and vectors"
   ((set-difference* '(1 2 3 4) '(2 4)) => (1 3))
   ((set-difference* #(1 2 3 4) #(2 4)) => #(1 3)))
  (:caption "Comparing by a key"
   ((set-difference* '(1 2 3) '(-2) :key #'abs) => (1 3)))
  (:caption "Comparing with a test"
   ((set-difference* '("a" "b") '("A") :test #'string-equal) => ("b")))
  (:caption "Sequences of different types are an error"
   ((set-difference* '(1 2) #(1)) :signals error)))

(cl-doc:examples plistp
  ((plistp '(:a 1 :b 2)) => (:a 1 :b 2))
  (:caption "Keys must be keywords unless symbols are allowed"
   ((plistp '(a 1)) => nil)
   ((plistp '(a 1) :allow-symbol-keys t) => (a 1)))
  (:caption "Every key needs a value"
   ((plistp '(:a 1 :b)) => nil))
  (:caption "The empty list gives NIL, as does anything that is not a plist"
   ((plistp nil) => nil)
   ((plistp 5) => nil)))

(cl-doc:examples delete-nth*
  (:caption "Removing an item from a vector"
   ((let ((v (vector 'a 'b 'c 'd)))
      (delete-nth* v 1)
      v)
    => #(a c d)))
  (:caption "Removing an item from a list"
   ((let ((l (list 1 2 3)))
      (delete-nth* l 0)
      l)
    => (2 3)))
  (:caption "The value is the new sequence"
   ((let ((v (vector 1 2 3)))
      (delete-nth* v 2))
    => #(1 2)))
  (:caption "An index beyond the end is an error"
   ((let ((v (vector 1 2 3)))
      (delete-nth* v 4))
    :signals error)))

(cl-doc:examples unlessf
  (:caption "Store a value when the place is NIL"
   ((let ((x nil))
      (unlessf x 42)
      x)
    => 42))
  (:caption "A place that is not NIL is left alone"
   ((let ((x 7))
      (unlessf x 42)
      x)
    => 7))
  (:caption "The value form is evaluated only when needed"
   ((let ((x 1) (n 0))
      (unlessf x (incf n))
      n)
    => 0))
  (:caption "Any generalized reference can be the place"
   ((let ((h (make-hash-table)))
      (unlessf (gethash :a h) 1)
      (unlessf (gethash :a h) 2)
      (gethash :a h))
    => 1 t)))

(cl-doc:examples divf
  ((let ((x 10))
     (divf x 4)
     x)
   => 5/2)
  (:caption "Without a divisor, the reciprocal"
   ((let ((x 4))
      (divf x)
      x)
    => 1/4)))

(cl-doc:examples multf
  ((let ((x 3))
     (multf x 5)
     x)
   => 15)
  ((let ((x 2.0))
     (multf x 1.5)
     x)
   => 3.0))
