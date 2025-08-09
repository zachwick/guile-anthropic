(use-modules (gnu)
             (gnu packages)
             (gnu packages guile)
             (gnu packages guile-xyz)
             (guix profiles))

(packages->manifest
 (list guile-3.0 guile-json))


