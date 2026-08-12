(defun c:TELNUM (/ num ent obj atts att val)

  (vl-load-com)

  (setq num (getint "\nEnter starting number <1>: "))
  (if (null num)
    (setq num 1)
  )

  (prompt "\nSelect telephone outlet blocks one by one. Press ENTER when finished.")

  (while (setq ent (car (entsel "\nSelect outlet: ")))

    (setq obj (vlax-ename->vla-object ent))

    (if (= :vlax-true (vla-get-HasAttributes obj))
      (progn

        (setq atts (vlax-invoke obj 'GetAttributes))

        (foreach att atts

          (if (= (strcase (vla-get-TagString att)) "TEL_NO")

            (progn

              (setq val (strcat "TEL-" (substr (itoa (+ num 1000)) 2)))

              (vla-put-TextString att val)

              (setq num (1+ num))

            )

          )

        )

      )

    )

  )

  (princ "\nFinished numbering.")

  (princ)

)