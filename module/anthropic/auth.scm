(define-module (anthropic auth)
  #:export (resolve-api-key resolve-version-header))

(define (resolve-api-key)
  (or (getenv "ANTHROPIC_API_KEY")
      (error "ANTHROPIC_API_KEY is not set")))

(define (resolve-version-header)
  (or (getenv "ANTHROPIC_VERSION")
      "2023-06-01"))


