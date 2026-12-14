(deftemplate array-info
   (slot name)
   (slot rows (type INTEGER))
   (slot cols (type INTEGER)))

(deftemplate element
   (slot array)
   (slot row (type INTEGER))
   (slot col (type INTEGER))
   (slot value (type NUMBER)))

(deftemplate query
   (slot array)
   (slot row (type INTEGER))
   (slot col (type INTEGER)))

(deffacts sparse-array
   (array-info (name A) (rows 100) (cols 100))
   (element (array A) (row 1) (col 5) (value 7))
   (element (array A) (row 20) (col 3) (value -4))
   (element (array A) (row 57) (col 81) (value 12))
   (element (array A) (row 100) (col 100) (value 9))
   (query (array A) (row 20) (col 3))
   (query (array A) (row 2) (col 2))
   (query (array A) (row 101) (col 1)))

(defrule get-nonzero
   ?q <- (query (array ?a) (row ?r) (col ?c))
   (element (array ?a) (row ?r) (col ?c) (value ?v))
   =>
   (retract ?q)
   (printout t ?a "[" ?r "," ?c "] = " ?v crlf))

(defrule get-zero
   ?q <- (query (array ?a) (row ?r) (col ?c))
   (array-info (name ?a) (rows ?m) (cols ?n))
   (test (and (<= 1 ?r ?m) (<= 1 ?c ?n)))
   (not (element (array ?a) (row ?r) (col ?c)))
   =>
   (retract ?q)
   (printout t ?a "[" ?r "," ?c "] = 0" crlf))

(defrule out-of-bounds
   ?q <- (query (array ?a) (row ?r) (col ?c))
   (array-info (name ?a) (rows ?m) (cols ?n))
   (test (not (and (<= 1 ?r ?m) (<= 1 ?c ?n))))
   =>
   (retract ?q)
   (printout t ?a "[" ?r "," ?c "] is out of bounds" crlf))

(defrule summary
   (declare (salience -10))
   (array-info (name ?a) (rows ?m) (cols ?n))
   =>
   (bind ?count 0)
   (bind ?sum 0)
   (do-for-all-facts ((?e element)) (eq ?e:array ?a)
      (bind ?count (+ ?count 1))
      (bind ?sum (+ ?sum ?e:value)))
   (printout t "Non-zero: " ?count " of " (* ?m ?n) ", sum = " ?sum crlf))
