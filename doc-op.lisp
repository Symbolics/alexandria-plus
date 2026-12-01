;;; -*- Mode: LISP; Base: 10; Syntax: ANSI-Common-Lisp; Package: ASDF -*-
;;; Copyright (c) 2026 by Symbolics Pte. Ltd. All rights reserved.
;;; SPDX-License-identifier: MS-PL

;;; A stand-in for an operation that ASDF does not have: DOC-OP, for building documentation,
;;; shaped like TEST-OP.  alexandria+.asd loads this file when ASDF has no DOC-OP, because
;;; the class must exist before a system definition that uses it is read.  It is not a
;;; component of the system.  Delete it when ASDF provides DOC-OP.

(in-package :asdf)

;;; A package that uses ASDF may already have a symbol of this name, which would conflict
;;; with the export.  One that names nothing is removed; one in use is kept, and shadowed.
(eval-when (:compile-toplevel :load-toplevel :execute)
  (let ((ours (intern (string '#:doc-op) :asdf)))
    (dolist (package (package-used-by-list :asdf))
      (multiple-value-bind (symbol status) (find-symbol (string ours) package)
	(when (and (member status '(:internal :external))
		   (not (eq symbol ours)))
	  (if (or (fboundp symbol) (boundp symbol) (find-class symbol nil))
	      (shadow (list symbol) package)
	      (unintern symbol package)))))
    (export (list ours) :asdf)))

(defclass doc-op (selfward-operation)
  ((selfward-operation :initform 'load-op :allocation :class))
  (:documentation "Operation for building the documentation of a system.
What is built, and where it is written, is for the system to say, in a PERFORM method."))

(defmethod perform ((o doc-op) (c component))
  nil)

(defmethod operation-done-p ((o doc-op) (c system))
  "Documenting a system is _never_ done."
  nil)
