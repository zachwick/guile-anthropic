(define-module (tests streaming-test)
  #:use-module (srfi srfi-64)
  #:export (suite))

(define (suite)
  (test-begin "streaming")
  (test-assert "load module" (begin (resolve-interface '(anthropic streaming)) #t))
  (test-end))


