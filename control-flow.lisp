;;; -*- Mode: LISP; Syntax: Ansi-Common-Lisp; Base: 10; Package: ALEXANDRIA+ -*-
;;; Copyright (c) 2025 Symbolics Pte. Ltd. All rights reserved.
(in-package #:alexandria+)
(named-readtables:in-readtable pythonic-string-reader:pythonic-string-syntax)

;; Alias alexandria's line-up-first to thread-first -- line-up-first is a macro and SBCL doesn't like this
;; (setf (fdefinition #'alexandria-2:line-up-first) 'thread-first)
;; (setf (fdefinition 'thread-first) (fdefinition 'alexandria-2:line-up-first))
;; (setf (fdefinition 'thread-first) (symbol-function 'alexandria-2:line-up-first))

(defmacro unlessf (place value-form &environment environment)
  """When PLACE is NIL, evaluate VALUE-FORM and save it there.

The subforms of PLACE are evaluated once.  VALUE-FORM is evaluated only when
PLACE is NIL.

@param place A generalized reference where the result will be stored: a form
  that can be the first argument of `setf`.
@param value-form The form to be evaluated and stored in PLACE if PLACE is NIL.
@return The value stored if PLACE was NIL, otherwise NIL.
@see unless setf
@examples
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
    => 1 t))"""
  (multiple-value-bind (vars vals store-vars writer-form reader-form)
      (get-setf-expansion place environment)
    `(let* ,(mapcar #'list vars vals)
       (unless ,reader-form
         (let ((,(car store-vars) ,value-form))
           ,writer-form)))))

