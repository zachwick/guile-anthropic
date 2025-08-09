(define-module (anthropic errors)
  #:export (raise-http-error))

(define (raise-http-error status message)
  (error (format #f "Anthropic HTTP error ~a: ~a" status message)))


