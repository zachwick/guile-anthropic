#! /usr/bin/env guile
!#

(add-to-load-path "module")
(use-modules (anthropic client))

(let* ((client (make-client))
       (response (send-message client
                  `((model . "claude-3-5-sonnet-20240620")
                    (max_tokens . 64)
                    (messages . (((role . "user") (content . "Hello"))))))))
  (write response)
  (newline))


