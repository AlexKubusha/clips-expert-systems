(deftemplate material
   (slot name))

(deftemplate fire
   (slot material)
   (slot class (allowed-values A B C D)))

(deffunction fire-class (?m)
   (switch ?m
      (case paper then A)
      (case wood then A)
      (case cloth then A)
      (case oil then B)
      (case gas then B)
      (case grease then B)
      (case electrical-equipment then C)
      (case magnesium then D)
      (case sodium then D)
      (case potassium then D)
      (default unknown)))

(deffunction extinguishers (?c)
   (switch ?c
      (case A then "water, water-based liquids, dry chemicals")
      (case B then "dry chemicals, carbon dioxide, foam, bromotrifluoromethane")
      (case C then "dry chemicals, carbon dioxide, bromotrifluoromethane")
      (case D then "trimethoxyboroxine, screened graphitized coke")))

(deffunction action (?c)
   (switch ?c
      (case A then "absorb heat or retard combustion")
      (case B then "exclude air, stop vapor release or the chain reaction")
      (case C then "use a nonconducting agent, cut the power if possible")
      (case D then "smother the fire and absorb heat, do not react with metals")))

(deffunction print-report (?m ?c)
   (printout t "Material: " ?m crlf)
   (printout t "Fire class " ?c "." crlf)
   (printout t "Extinguishers: " (extinguishers ?c) "." crlf)
   (printout t "Action: " (action ?c) "." crlf))

(deffunction add-materials ($?list)
   (foreach ?m ?list
      (assert (material (name ?m)))))

(defrule identify
   (material (name ?m))
   (test (neq (fire-class ?m) unknown))
   =>
   (assert (fire (material ?m) (class (fire-class ?m)))))

(defrule advise
   (fire (material ?m) (class ?c))
   =>
   (print-report ?m ?c))

(defrule unknown-material
   (material (name ?m))
   (test (eq (fire-class ?m) unknown))
   =>
   (printout t "Unknown material: " ?m "." crlf))
