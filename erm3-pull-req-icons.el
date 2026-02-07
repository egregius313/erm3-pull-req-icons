;;; erm3-pull-req-icons.el --- Icons for pull request states  -*- lexical-binding: t; -*-
;;
;; Copyright (C) 2026 Edward Minnix III
;;
;; Author: Edward Minnix III <egregius313@gmail.com>
;; Maintainer: Edward Minnix III <egregius313@gmail.com>
;; Created: February 06, 2026
;; Modified: February 06, 2026
;; Version: 0.0.1
;; Keywords: abbrev bib c calendar comm convenience data docs emulations extensions faces files frames games hardware help hypermedia i18n internal languages lisp local maint mail matching mouse multimedia news outlines processes terminals tex text tools unix vc wp
;; Homepage: https://github.com/egregius313/erm3-pull-req-icons
;; Package-Requires: ((emacs "25.1") (nerd-icons "0.1.0"))
;;
;; This file is not part of GNU Emacs.
;;
;;; Commentary:
;;
;;  
;;
;;; Code:
(require 'nerd-icons)

(defconst erm3-pull-req-icons-open
  (propertize (nerd-icons-octicon "nf-oct-git_pull_request")
              'face 'erm3-pull-req-faces-open)
  "Face for open pull requests.")

(defconst erm3-pull-req-icons-closed
  (propertize (nerd-icons-octicon "nf-oct-git_pull_request_closed")
              'face 'erm3-pull-req-faces-closed)
  "Face for closed pull requests")

(defconst erm3-pull-req-icons-draft
  (propertize (nerd-icons-octicon "nf-oct-git_pull_request_draft")
              'face 'erm3-pull-req-faces-draft)  
  "Face for draft pull requests.")

(defconst erm3-pull-req-icons-merged
  (propertize (nerd-icons-octicon "nf-oct-git_merge")
              'face 'erm3-pull-req-faces-merged)
  "Face for merged pull requests.")

(defun erm3-pull-req-icons-for-state (state)
  "Get the appropriate icon for `STATE'."
  (pcase state
    ("OPEN" erm3-pull-req-icons-open)
    ("CLOSED" erm3-pull-req-icons-closed)
    ("MERGED" erm3-pull-req-icons-merged)
    ("DRAFT" erm3-pull-req-icons-draft)))

(provide 'erm3-pull-req-icons)
;;; erm3-pull-req-icons.el ends here
