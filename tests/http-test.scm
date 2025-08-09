(define-module (tests http-test)
  #:use-module (srfi srfi-64)
  #:export (suite))

(define (suite)
  (test-begin "http")
  (test-assert "load module" (begin (resolve-interface '(anthropic http)) #t))
  (test-end))


