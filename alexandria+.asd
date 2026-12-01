;;; -*- Mode: LISP; Base: 10; Syntax: ANSI-Common-Lisp; Package: ASDF -*-
;;; Copyright (c) 2021-2024,2026 by Symbolics Pte. Ltd. All rights reserved.
;;; SPDX-License-identifier: MS-PL

;;; ASDF has no DOC-OP yet.  Until it does, doc-op.lisp defines it.  It must be loaded
;;; before the forms below are read.
(unless (find-class (find-symbol* '#:doc-op '#:asdf nil) nil)
  (load (subpathname (or *load-truename* (current-lisp-file-pathname)) "doc-op.lisp")))

(defsystem "alexandria+"
  :description "A conservative set of extensions to Alexandria utilities."
  :long-description "Utilities not in Alexandria, UIOP or OSICAT."
  :author "Steven Nunez <steve@symbolics.tech>"
  :homepage "https://github.com/Symbolics/alexandria-plus"
  :license :MS-PL
  :version "1.2.4"
  :depends-on ("alexandria" "named-readtables" "pythonic-string-reader")
  :components ((:file "pkgdcl")
	       (:file "lists")
	       (:file "types")
	       (:file "numbers")
	       (:file "sequences")
	       (:file "definitions")
	       (:file "control-flow")
	       (:file "sets"))
  :in-order-to ((test-op (test-op :alexandria+/tests))
		;; Only DOC-OP needs cl-doc; loading and testing do not.
		(doc-op (load-op "cl-doc")))
  ;; Writes the reference pages to reference/alexandria+/ and has Quarto render the
  ;; project (see _quarto.yml) into docs/.
  :perform (doc-op (o s)
		   (symbol-call :cl-doc :document-system "alexandria+"
				:output (system-relative-pathname
					 "alexandria+" "reference/alexandria+/")
				:render t)))

(defsystem "alexandria+/tests"
  :description "Unit tests for the ALEXANDRIA+ library."
  :license :MS-PL
  :depends-on ("alexandria+" "clunit2")
  :pathname "tests/"
  :components ((:file "pkgdcl")
	       (:file "tests"))
  :perform (test-op (o s)
		    (let* ((*print-pretty* t) ;work around clunit issue #9
			   (report (symbol-call :clunit :run-suite
						(find-symbol* :alexandria+ ;test suite
							      :alexandria+/tests) ;package
						:use-debugger nil))
			   (failed (symbol-call :clunit :failed report))
			   (errors (symbol-call :clunit :errors report)))
		      ;; RUN-SUITE returns its report whatever the outcome, so check it.
		      (unless (and (zerop failed) (zerop errors))
			(error "The ALEXANDRIA+ tests did not pass: ~D failed, ~D with errors."
			       failed errors)))))
