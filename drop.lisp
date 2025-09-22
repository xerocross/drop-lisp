
(delete-package :drop-repl)
(defpackage :drop-repl
  (:use :cl)                             ; inherit CL’s external symbols
  (:export)) ; public API

(in-package :audiobooks)

(with-open-file (stream "/home/adam/Documents/Odin/Hephaestus/Projects/drop-lisp/example.txt"
			:direction :output
			:if-exists :append
			:if-does-not-exist :create)
  (write-line "this is a test" stream)
  )


(defun get-timestamp
    (multiple-value-bind (sec min hr day mon yr dow dst tz)
	(get-decoded-time)
      (format nil "~4,'0D~2,'0D~2,'0D~2,'0D~2,'0D~2,'0D"
              yr mon day hr min sec)))
