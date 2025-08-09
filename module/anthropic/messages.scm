(define-module (anthropic messages)
  #:use-module (anthropic http)
  #:export (send-message))

(define (send-message client params)
  (perform-request client 'POST "/v1/messages" params))


