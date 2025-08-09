(define-module (anthropic private json)
  #:export (encode-json decode-json))

(define (ensure-json-available)
  (catch #t
    (lambda () (resolve-interface '(json)))
    (lambda (key . args)
      (error "guile-json not found; please install the 'guile-json' package"))))

(define (encode-json obj)
  (let ((json (ensure-json-available)))
    ((module-ref json 'scm->json-string) obj)))

(define (decode-json str)
  (let ((json (ensure-json-available)))
    ((module-ref json 'json-string->scm) str)))


