(deftemplate sensor
   (slot id (type INTEGER) (range 1 10))
   (slot state (allowed-values good faulty)))

(deftemplate alarm)

(deffunction load-sensors ($?bad)
   (loop-for-count (?i 1 10) do
      (if (member$ ?i ?bad)
         then (assert (sensor (id ?i) (state faulty)))
         else (assert (sensor (id ?i) (state good)))))
   (return))

(deffunction count-faulty ()
   (length$ (find-all-facts ((?s sensor)) (eq ?s:state faulty))))

(defrule warning
   (not (alarm))
   (sensor (id ?a) (state faulty))
   (sensor (id ?b&:(> ?b ?a)) (state faulty))
   (sensor (id ?c&:(> ?c ?b)) (state faulty))
   =>
   (assert (alarm))
   (printout t "WARNING! Faulty sensors: " (count-faulty) crlf))

(defrule no-warning
   (declare (salience -10))
   (not (alarm))
   =>
   (printout t "No warning. Faulty sensors: " (count-faulty) crlf))
