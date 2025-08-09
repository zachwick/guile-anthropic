#! /usr/bin/env guile
!#

(add-to-load-path "module")
(use-modules (anthropic client))

(let ((client (make-client)))
  (send-message/stream client '() (lambda (event) (write event) (newline))))


