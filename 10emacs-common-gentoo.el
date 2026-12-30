(let ((path (getenv "INFOPATH"))
      (re "\\`/usr/share\\>"))
  (and path
       (boundp 'configure-info-directory)
       (string-match re configure-info-directory)
       ;; Move Emacs Info dir before anything else in /usr/share
       (let* ((p (cons nil (split-string path ":")))
              (q p))
         (while (and (cdr q)
                     (not (string-match re (cadr q)))
                     (not (equal (cdr q) '(""))))
           (setq q (cdr q)))
         (setcdr q (cons configure-info-directory
                         (delete configure-info-directory (cdr q))))
         (setenv "INFOPATH" (mapconcat #'identity (cdr p) ":")))))

(if (daemonp)
    ;; Restart the server if signal SIGUSR1 is received
    (define-key special-event-map [sigusr1] #'server-start))
