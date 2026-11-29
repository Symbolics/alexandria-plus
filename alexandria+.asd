;;; -*- Mode: LISP; Base: 10; Syntax: ANSI-Common-Lisp; Package: ASDF -*-
;;; Copyright (c) 2021-2024,2026 by Symbolics Pte. Ltd. All rights reserved.
;;; SPDX-License-identifier: MS-PL

;;; ASDF has no DOC-OP yet.  Until it does, the stand-in system ASDF-DOC-OP defines it.
;;; It must be loaded before the forms below are read.
(unless (find-symbol (string '#:doc-op) '#:asdf)
  (asdf:load-system "asdf-doc-op"))

(defsystem "alexandria+"
  :description "A conservative set of extensions to Alexandria utilities."
  :long-description "Utilities not in Alexandria, UIOP or OSICAT."
  :author "Steven Nunez <steve@symbolics.tech>"
  :homepage "https://github.com/Symbolics/alexandria-plus"
  :license :MS-PL
  :version "1.2.4"
  :depends-on ("alexandria")
  :components ((:file "pkgdcl")
	       (:file "lists")
	       (:file "types")
	       (:file "numbers")
	       (:file "sequences")
	       (:file "definitions")
	       (:file "control-flow")
	       (:file "sets"))
  :in-order-to ((test-op (test-op :alexandria+/tests))
		(doc-op (doc-op :alexandria+/docs))))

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

(defsystem "alexandria+/examples"
  :description "Documentation examples for the ALEXANDRIA+ library."
  :license :MS-PL
  :depends-on ("alexandria+" "cl-doc-core")
  :pathname "examples/"
  :components ((:file "examples")))

(defsystem "alexandria+/docs"
  :description "The documentation of the ALEXANDRIA+ library, written to docs/."
  :license :MS-PL
  :depends-on ("alexandria+" "alexandria+/examples" "cl-doc")
  :perform (doc-op (o s)
		   ;; Writes the reference pages to reference/alexandria+/ and has Quarto
		   ;; render the project (see _quarto.yml) into docs/.
		   (symbol-call :cl-doc :document-system "alexandria+"
				:output (system-relative-pathname
					"alexandria+" "reference/alexandria+/")
				:render t)))
