(defun c:TELNUM (/ ss i ent obj att start num)

  (setq start (getint "\nEnter starting number <1>: "))
  (if (null start) (setq start 1))

  (prompt "\nSelect telephone outlet blocks: ")
  (setq ss (ssget '((0 . "INSERT")(2 . "telephone outlet"))))

  (if ss
    (progn
      (setq i 0
            num start)

      (while (< i (sslength ss))

        (setq ent (ssname ss i))
        (setq obj (vlax-ename->vla-object ent))

        (vlax-for att (vla-get-Attributes obj)

          (if (= (strcase (vla-get-TagString att)) "TEL_NO")
            (vla-put-TextString
              att
              (strcat "TEL-" (substr (itoa (+ num 1000)) 2))
            )
          )
        )

        (setq num (1+ num))
        (setq i (1+ i))
      )

      (prompt "\nTelephone outlets renumbered successfully.")
    )

    (prompt "\nNo telephone outlet blocks selected.")
  )

  (princ)
)