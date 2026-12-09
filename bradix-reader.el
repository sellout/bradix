;;; bradix-reader.el --- Reader extension for Bradix  -*- lexical-binding: t; -*-

;;; Commentary:

;;; Code:

(require 'bradix)
(require 'elisp-reader)

(elisp-reader-def-syntax
 ?⠼
 (lambda (in _ch)
   (bradix-parse (elisp-reader-read-while
                  in
                  (lambda (ch)
                    (not (elisp-reader-whitespace? ch)))))))

(provide 'bradix-reader)
;;; bradix-reader.el ends here
