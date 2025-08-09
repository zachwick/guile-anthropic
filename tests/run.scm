#! /usr/bin/env guile
!#

(add-to-load-path "module")

(use-modules (srfi srfi-64)
             (anthropic client))

(test-begin "guile-anthropic-smoke")

(test-assert "make-client constructs client"
  (let ((c (make-client #:api-key "test" #:anthropic-version "2023-06-01" #:base-url "https://example.com")))
    (and (pair? c) (assoc-ref c 'base-url))))

(test-end)


