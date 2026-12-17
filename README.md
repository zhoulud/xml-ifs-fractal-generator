# Projet XML

Nom Prénom : ZHOU Ludovic
Numéros étudiants : 22300237

---

## FICHIERS

1. ifs.xml   — données : formes de base + ensembles de transformations
2. ifs.xsd   — schéma XSD de validation
3. ifs.xsl   — feuille XSLT de génération SVG
4. Makefile  — exemples de commandes prêts à l'emploi

---

## PRÉREQUIS

xsltproc  — pour appliquer la feuille XSLT \
xmllint — pour valider le XML

---

## VALIDATION DU XML

xmllint --noout --schema ifs.xsd ifs.xml

---

## GÉNÉRATION D'UN SVG — SYSTÈME ÉLÉMENTAIRE

xsltproc \\\
--param shape "'`id_forme`'" \\\
--param transformset "'`id_transformset`'" \\\
--param rank `entier` \\\
[options supplémentaires] \\\
ifs.xsl ifs.xml > sortie.svg

Formes disponibles: triangle | square | pentagon | isosceles_triangle \
Transformsets disponibles: spiral-triangle | spiral-square | spiral-pentagon | sierpinski-triangle | sierpinski-carpet | sierpinski-pentagon |sierpinski-pentagon-id

Options supplémentaires (toutes facultatives) :
--param width `px` largeur SVG (défaut 500)
--param height `px` hauteur SVG (défaut 500)
--param scale-factor `px` rayon du cercle unité (défaut 220)
--param stroke-width `réel` épaisseur du trait (défaut 0.5)
--param fill "'`color1`'" couleur de remplissage de la forme (défaut 'blue')
--param stroke "'`color2`'" couleur du trait (défaut 'black')

---

## GÉNÉRATION D'UN SVG — SYSTÈME COMPOSÉ (F^k1 puis G^k2)

xsltproc \\\
--param shape "'`id_forme`'" \\\
--param transformset "'`id_transformset1`'" \\\
--param rank `4` \\\
--param transformset2 "'`id_transformset2`'" \\\
--param rank2 `4` \\\
ifs.xsl ifs.xml > composed.svg

---

## TOUT GÉNÉRER D'UN COUP

make all
