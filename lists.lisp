;;; -*- Mode: LISP; Syntax: Ansi-Common-Lisp; Base: 10; Package: ALEXANDRIA+ -*-
;;; Copyright (c) 2021 Symbolics Pte. Ltd. All rights reserved.
(in-package #:alexandria+)
(named-readtables:in-readtable pythonic-string-reader:pythonic-string-syntax)

;;; Utilities for working with a/p lists.

;;; See https://github.com/fukamachi/assoc-utils
;;; He duplicates some functions in alexandria, so we'll pull it in piecemeal

;;; alists

#+nil
(defvar *assoc-test* #'equal "Global equality test for assoc")

(defun alistp (value)
  """Returns T if VALUE is an ALIST."""
  (or (null value)
      (and (consp value)
           (mapl (lambda (tree)
                   (unless (and (consp (first tree))
                                (not (consp (first (first tree))))
                                (listp (rest tree)))
                     (return-from alistp nil)))
                 value)
           t)))

(deftype alist ()
  """Type designator for ALIST. Implemented as a SATISFIES type, hence not recommended for performance intensive use. Main usefullness as a type designator of the expected type in a TYPE-ERROR."""
  '(satisfies alistp))

#+nil
(defun cdr-assoc (item alist &key (test *assoc-test* testp))	;this is the name LispWorks uses
  "CDR-ASSOC returns the cdr of the first cons in the alist ALIST that satisfies the test, or nil if no element of ALIST matches.  The arguments are all as specified for the Common Lisp function ASSOC."
  (declare (ignore testp))
  (cdr (assoc item alist :test test)))

(defun alist-keys (alist)
  """Returns a list of the keys in ALIST."""
  (mapcar #'car alist))

(defun alist-values (alist)
  """Returns a list of the values in ALIST."""
  (mapcar #'cdr alist))



;;; plists

(defun plistp (value &key (allow-symbol-keys nil))
  """Returns VALUE if it is a properly formed PLIST, NIL otherwise.
If ALLOW-SYMBOL-KEYS is not nil, keys may be either symbols or keywords.

A properly formed plist is a list of alternating keys and values, so it has an
even number of elements.  By default every key must be a keyword.  The empty
list is a plist, but for it the result is NIL, as it is for a value that is not
a plist.

@param value The object to test.
@param allow-symbol-keys If true, any symbol is accepted as a key.  If NIL, the
  default, only keywords are.
@return VALUE if it is a plist, otherwise NIL.
@see plist plist-keys plist-values
@examples
  ((plistp '(:a 1 :b 2)) => (:a 1 :b 2))
  (:caption "Keys must be keywords unless symbols are allowed"
   ((plistp '(a 1)) => nil)
   ((plistp '(a 1) :allow-symbol-keys t) => (a 1)))
  (:caption "Every key needs a value"
   ((plistp '(:a 1 :b)) => nil))
  (:caption "The empty list gives NIL, as does anything that is not a plist"
   ((plistp nil) => nil)
   ((plistp 5) => nil))"""
  (when (listp value)
    (loop :for rest :on value :by #'cddr
	  :unless (and (if allow-symbol-keys
			   (symbolp (car rest))
			   (keywordp (car rest)))
                    (cdr rest))
       :do (return nil)
	  :finally (return value))))

(deftype plist ()
  """Type designator for PLIST. Implemented as a SATISFIES type, hence not recommended for performance intensive use. Main usefullness as a type designator of the expected type in a TYPE-ERROR."""
  '(satisfies plistp))

(defun plist-keys (plist)
  """Return the keys of PLIST"""
  (when (not (plistp plist))
    (error "~S is not a plist, it is a ~S" plist (type-of plist)))
  (let (keys)
    (alexandria:doplist (k v plist)
      (push k keys))
    (reverse keys)))

(defun plist-values (plist)
  """Return the values of PLIST"""
  (when (not (plistp plist))
    (error "~S is not a plist, it is a ~S" plist (type-of plist)))
  (let (vals)
    (alexandria:doplist (k v plist)
      (push v vals))
    (reverse vals)))
