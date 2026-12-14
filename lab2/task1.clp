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
