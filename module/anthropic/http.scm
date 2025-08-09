(define-module (anthropic http)
  #:use-module (web client)
  #:use-module (web response)
  #:use-module (ice-9 rdelim)
  #:use-module (ice-9 optargs)
  #:use-module (anthropic private json)
  #:use-module (anthropic errors)
  #:export (make-http-client perform-request))

(define* (make-http-client #:key (base-url "https://api.anthropic.com") api-key anthropic-version)
  (let ((headers `(("content-type" . "application/json")
                   ("x-api-key" . ,api-key)
                   ("anthropic-version" . ,anthropic-version))))
    `((base-url . ,base-url)
      (headers . ,headers))))

(define* (perform-request client method path body #:key (headers '()))
  (let* ((base-url (assoc-ref client 'base-url))
         (base-headers (assoc-ref client 'headers))
         (url (string-append base-url path))
         (all-headers (append headers base-headers))
         (payload (and body (encode-json body)))
         (resp (http-request url
                             #:method method
                             #:headers all-headers
                             #:body payload)))
    (let ((status (response-code resp))
          (port (response-port resp)))
      (let ((text (read-string port)))
        (if (and (>= status 200) (< status 300))
            (if (> (string-length text) 0) (decode-json text) '())
            (raise-http-error status text))))))


