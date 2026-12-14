(defrule find-by-name
   (person (name $?name&:(eq ?name (create$ Berta Ida))))
   =>
   (printout t "Found: " (implode$ ?name) crlf))
