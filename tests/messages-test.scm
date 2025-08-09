(define-module (tests messages-test)
  #:use-module (srfi srfi-64)
  #:export (suite))

(define (suite)
  (test-begin "messages")
  (test-assert "load module" (begin (resolve-interface '(anthropic messages)) #t))
  (test-end))


