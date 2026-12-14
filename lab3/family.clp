(deftemplate family-relation
   (slot relation (allowed-values father mother parents))
   (slot child)
   (multislot persons))

(deftemplate family-role
   (slot person)
   (slot role (allowed-values father mother son)))

(deftemplate gender
   (slot person)
   (slot sex (allowed-values male female)))

(deffacts john-family
   (family-relation (relation father) (child John) (persons Tom))
   (family-relation (relation mother) (child John) (persons Susan))
   (family-relation (relation parents) (child John) (persons Tom Susan))
   (family-role (person Tom) (role father))
   (family-role (person Susan) (role mother))
   (family-role (person John) (role son))
   (gender (person Tom) (sex male))
   (gender (person Susan) (sex female))
   (gender (person John) (sex male)))

(defrule father-of
   (declare (salience 90))
   (family-relation (relation father) (child ?c) (persons ?f))
   =>
   (printout t "The father of " ?c " is " ?f "." crlf))

(defrule mother-of
   (declare (salience 80))
   (family-relation (relation mother) (child ?c) (persons ?m))
   =>
   (printout t "The mother of " ?c " is " ?m "." crlf))

(defrule parents-of
   (declare (salience 70))
   (family-relation (relation parents) (child ?c) (persons ?f ?m))
   =>
   (printout t "The parents of " ?c " are " ?f " and " ?m "." crlf))

(defrule is-father
   (declare (salience 60))
   (family-role (person ?p) (role father))
   =>
   (printout t ?p " is a father." crlf))

(defrule is-mother
   (declare (salience 50))
   (family-role (person ?p) (role mother))
   =>
   (printout t ?p " is a mother." crlf))

(defrule is-son
   (declare (salience 40))
   (family-role (person ?p) (role son))
   =>
   (printout t ?p " is a son." crlf))

(defrule tom-gender
   (declare (salience 30))
   (gender (person Tom) (sex ?s))
   =>
   (printout t "Tom is a " ?s "." crlf))

(defrule susan-gender
   (declare (salience 20))
   (gender (person Susan) (sex ?s))
   =>
   (printout t "Susan is a " ?s "." crlf))

(defrule john-gender
   (declare (salience 10))
   (gender (person John) (sex ?s))
   =>
   (printout t "John is a " ?s "." crlf))
