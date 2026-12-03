;;; install-packages.el --- Build-time install of Emacs packages  -*- lexical-binding: t -*-
;; Run with: emacs --batch -l install-packages.el
;; Add packages to the list below; they become available to every user of the image.

(require 'package)
(setq package-user-dir "/usr/share/emacs/site-lisp/elpa"
      package-archives '(("gnu"    . "https://elpa.gnu.org/packages/")
                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")
                         ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)
(package-refresh-contents)

(dolist (pkg '(evil
               evil-collection
               evil-surround
               vertico
               orderless
               marginalia
               consult
               corfu
               magit
               eat
               envrc
               yaml-mode
               markdown-mode
               go-mode
               dockerfile-mode))
  (unless (package-installed-p pkg)
    (package-install pkg)))

;; Fail the image build if anything is missing.
(dolist (pkg '(evil evil-collection magit))
  (unless (package-installed-p pkg)
    (error "Package %s failed to install" pkg)))
