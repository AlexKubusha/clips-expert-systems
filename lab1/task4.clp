(deftemplate person
   (slot name)
   (slot age)
   (slot gender))

(deffacts people
   (person (name Ivan) (age 20) (gender male))
   (person (name Berta) (age 19) (gender female))
   (person (name Olena) (age 25) (gender female)))
