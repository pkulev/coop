(declare (unit coop)
         (uses coop-scripts))

(import (chicken process-context)
        (chicken platform)
        (chicken file)
        filepath
        fmt
        getopt-long
        matchable)

(define (create-venv-directories path)
  (fmt #t "Creating Chicken "(chicken-version) " virtual environment in " path nl)
  (create-directory path)
  (create-directory (filepath:join-path (list path "bin")))
  (create-directory (filepath:join-path (list path "lib")))
  (create-directory (filepath:join-path (list path "bin"))))


(define (initialize-venv path)
  (create-venv-directories path)
  (generate-activation-scripts path))

(define options
  `((help "Show this help."
          (single-char #\h))
    (copy "Copy Chicken libraries instead of symlinking."
          (single-char #\c)
          (value #f))))

(define (print-help code)
  (fmt #t "Create a virtual environment for developing Chicken Scheme projects." nl nl)
  (fmt #t "Usage: coop [OPTIONS] [PATH]" nl nl)
  (fmt #t "Agruments:" nl)
  (fmt #t " [PATH]  The path to the virtual environment to create" nl nl)
  (fmt #t "Options:" nl)
  (fmt #t (usage options) "")
  (exit code))

(define (get-rest-args args)
  (cdr (assoc '@ args)))

(define (get-venv-path rest-args)
  (when (> (length rest-args) 1)
    (print-help 1))

  (or (and (= (length rest-args) 0) ".coop")
      (car rest-args)))

(define (main)
  (let* ((raw-args (command-line-arguments))
         (args (getopt-long raw-args options))
         (rest-args (get-rest-args args)))

    (when (assoc 'help args)
      (print-help 0))

    (initialize-venv (get-venv-path rest-args))))
