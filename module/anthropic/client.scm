(define-module (anthropic client)
  #:use-module (ice-9 optargs)
  #:use-module (anthropic auth)
  #:use-module (anthropic http)
  #:use-module ((anthropic messages) #:prefix msg:)
  #:use-module ((anthropic streaming) #:prefix str:)
  #:export (make-client send-message send-message/stream))

(define* (make-client #:key api-key base-url anthropic-version)
  (let* ((resolved-api-key (or api-key (resolve-api-key)))
         (resolved-version (or anthropic-version (resolve-version-header))))
    (make-http-client #:base-url (or base-url "https://api.anthropic.com")
                      #:api-key resolved-api-key
                      #:anthropic-version resolved-version)))

(define (send-message client params)
  (msg:send-message client params))

(define (send-message/stream client params handler)
  (str:send-message/stream client params handler))


