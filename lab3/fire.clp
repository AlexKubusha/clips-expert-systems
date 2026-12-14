(deftemplate material
   (slot name))

(deftemplate fire
   (slot class (allowed-values A B C D)))

(defrule class-a
   (material (name paper|wood|cloth))
   =>
   (assert (fire (class A))))

(defrule class-b
   (material (name oil|gas|grease))
   =>
   (assert (fire (class B))))

(defrule class-c
   (material (name electrical-equipment))
   =>
   (assert (fire (class C))))

(defrule class-d
   (material (name magnesium|sodium|potassium))
   =>
   (assert (fire (class D))))

(defrule extinguish-a
   (fire (class A))
   =>
   (printout t "Fire class A." crlf)
   (printout t "Extinguishers: water, water-based liquids, dry chemicals." crlf)
   (printout t "Action: absorb heat or retard combustion." crlf))

(defrule extinguish-b
   (fire (class B))
   =>
   (printout t "Fire class B." crlf)
   (printout t "Extinguishers: dry chemicals, carbon dioxide, foam, bromotrifluoromethane." crlf)
   (printout t "Action: exclude air, stop vapor release or the chain reaction." crlf))

(defrule extinguish-c
   (fire (class C))
   =>
   (printout t "Fire class C." crlf)
   (printout t "Extinguishers: dry chemicals, carbon dioxide, bromotrifluoromethane." crlf)
   (printout t "Action: use a nonconducting agent, cut the power if possible." crlf))

(defrule extinguish-d
   (fire (class D))
   =>
   (printout t "Fire class D." crlf)
   (printout t "Extinguishers: trimethoxyboroxine, screened graphitized coke." crlf)
   (printout t "Action: smother the fire and absorb heat, do not react with metals." crlf))
