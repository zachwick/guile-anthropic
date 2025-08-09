(define-module (tests types-test)
  #:use-module (srfi srfi-64)
  #:export (suite))

(define (suite)
  (test-begin "types")
  (test-assert "load module" (begin (resolve-interface '(anthropic types)) #t))
  (test-end))


