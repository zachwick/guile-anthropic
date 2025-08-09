(define-module (anthropic types)
  #:export (message-params?))

(define (message-params? obj)
  (list? obj))


