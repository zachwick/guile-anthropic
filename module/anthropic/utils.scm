(define-module (anthropic utils)
  #:export (alist-merge alist-merge-right))

(define (alist-merge left right)
  (append right left))

(define (alist-merge-right . lists)
  (fold alist-merge '() (reverse lists)))


