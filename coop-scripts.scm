(declare (unit coop-scripts))

(import (chicken file posix)
        (chicken irregex)
        (chicken platform)
        filepath
        fmt
        srfi-1)


(define activate.bash #<<EOF
#!/bin/bash

export CHICKEN_PREFIX="{{prefix}}"
export CHICKEN_ENV="{{env}}"
export CHICKEN_INSTALL_PREFIX=$CHICKEN_ENV
export CHICKEN_INSTALL_REPOSITORY=$CHICKEN_INSTALL_PREFIX/lib
export PATH=$CHICKEN_INSTALL_PREFIX/bin:$CHICKEN_PREFIX/bin:$PATH
export CHICKEN_REPOSITORY_PATH="$CHICKEN_INSTALL_REPOSITORY:{{sys-repo}}"

# chicken-doc repo defaults to being in system shared dir when unset;
# preserve this behavior for local envs.
if [ -z "${CHICKEN_DOC_REPOSITORY+x}" ]; then
    export CHICKEN_DOC_REPOSITORY=$CHICKEN_INSTALL_PREFIX/share/chicken-doc
fi

deactivate() {
    # reset old environment variables
    echo "Deactivating env!"
}
EOF
)

(define (render-template template environment)
  "Render a TEMPLATE string using ENVIRONMENT association list."
  (irregex-replace/all
   "{{([A-Za-z0-9_-]+)}}"
   template
   (lambda (m)
     (let ((key (string->symbol (irregex-match-substring m 1))))
       (or (alist-ref key environment)
           (error 'render-template "missing value for key" key))))))

;; FIXME: chicken.platform:chicken-home is DEPRECATED.
(define chicken-prefix
  ;; Note: If we compile, we can obtain prefix via foreign-variable, but
  ;;       it is not exposed by default. Otherwise, we just assume chicken-home
  ;;       is the default and reverse engineer the prefix.
  (let ((m (irregex-match "(.+)/share/chicken" (chicken-home))))
    (if m
        (irregex-match-substring m 1)
        (error "Unable to determine chicken prefix from " (chicken-home)))))

(define (generate-activation-scripts venv-path)
  (let* ((bin-path (filepath:join-path (list venv-path "bin")))
        (script-base-path (filepath:join-path (list bin-path "activate"))))
    (fmt #t "Generating " script-base-path nl)
    (with-output-to-file script-base-path
      (lambda () (print (render-template activate.bash
                                         `((prefix . ,chicken-prefix)
                                           (env . ,venv-path)
                                           (sys-repo . ,(last (repository-path))))))))
    (set! (file-permissions script-base-path) #o0644)))
