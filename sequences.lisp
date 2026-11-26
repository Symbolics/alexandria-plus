;;; -*- Mode: LISP; Syntax: Ansi-Common-Lisp; Base: 10; Package: ALEXANDRIA+ -*-
;;; Copyright (c) 2026 Symbolics Pte. Ltd. All rights reserved.
(in-package #:alexandria+)

(defun delete-nth (sequence n)
  "Return SEQUENCE with the Nth item removed.
Note: DELETE-IF makes no guarantee of being destructive, so you cannot rely on this side-effect.  You must SETF the original sequence to the values returned from this function, or use the modify-macro DELETE-NTH*"
  (check-type sequence sequence)
  (delete-if (constantly t) sequence :start n :count 1))

(define-modify-macro delete-nth* (n)
  delete-nth
  "Remove the Nth item from the sequence in PLACE and store the result in PLACE.

As with `delete-nth`, the original sequence may or may not be modified, so use
the new value of PLACE rather than the original sequence.

@param place A place that holds a sequence.
@param n The index of the item to remove, counting from zero.  If N is equal to
  the length of the sequence, nothing is removed.
@return The new value of PLACE, the sequence without its Nth item.
@signals type-error If PLACE does not hold a sequence.
@signals error If N is negative or greater than the length of the sequence.
@see delete-nth")
