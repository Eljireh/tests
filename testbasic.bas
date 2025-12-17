10  REM Jeu de devinette de lettres en BASIC
20  REM Génère un nombre aléatoire entre 65 et 90
30  REM (Codes ASCII de A et de Z)
40  NUM = (INT(RND * 26)) +  65
50  CA$ = CHR$(NUM)
60  CLS
70  PRINT "*** Jeu de devinette de lettres***"
80  PRINT
90  PRINT "Je pense à une lettre..."
100 INPUT "Quelle lettre proposez-vous ?"; UG$
110 TR = TR + 1
120 IF (UG$ > CA$) THEN GOTO 150
130 IF (UG$ < CA$) THEN GOTO 180
140 GOTO 210
150 PRINT "Lettre trop haute"
160 PRINT "Recommencez..."
170 GOTO 200
180 PRINT "Lettre trop basse"
190 PRINT "Recommencez"
200 GOTO 100
210 REM Si le joueur a trouvé
220 PRINT "***Félicitations, vous avez trouvé !***"
230 PRINT "Vous avez trouvé en "; TR; "essais."
240 END