' Le QuickBASIC permet de remplacer REM par une apostrophe
' Jeu de devinette de lettres

num = (INT(RND * 26)) +  65   ' Génère un nombre aléatoire
                                 ' entre 65 et 90
                                 ' (Codes ASCII de A et Z)
compans$ = CHR$(num          ' Convertit le nombre en lettre
tries 0

CLS   ' Vide l'écran
PRINT "*** Jeu de devinette de lettres ***"
PRINT "Je pense à une lettre..."

DO
    INPUT "Quelle lettre proposez-vous ?"; userguess$
    tries = tries + 1
    IF (userguess$ > compans$) THEN
       PRINT "Lettre trop haute"
       PRINT "Recommencez"
    ELSE
       IF (userguess$ < compans$) THEN
          PRINT "Lettre trop basse"
          PRINT "Recommencez"
       END IF
    END IF
LOOP WHILE (userguess$ <> compans$)      ' Quitter quand
                                         ' la lettre est trouvée
' Annoncer la réussite
PRINT "**Félicitations, vous avez trouvé !***"
PRINT "Vous avez utilisé "; tries; "essais."
END