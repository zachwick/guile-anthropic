(define-module (tests errors-test)
  #:use-module (srfi srfi-64)
  #:export (suite))

(define (suite)
  (test-begin "errors")
  (test-assert "load module" (begin (resolve-interface '(anthropic errors)) #t))
  (test-end))


