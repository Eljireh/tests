PROGRAM People;
USES Crt;
TYPE PersonTypes = (Employee, Vendor, Customer);
   PersonString = STRING[9];
   PersonRecord = RECORD
                    Name:     PersonString;
                    Balance:  WORD;
                   END;
   PersonNameArray = ARRAY[PersonTypes] OF PersonRecord;
CONST People: PersonNameArray =
              ((Name: 'Sally'; Balance: 323.56),
               (Name: 'Ted';   Balance:   0.00),
               (Name: 'John';  Balance: 1212.37));
VAR Person: PersonTypes;

{Sortie}
BEGIN
   CLRSRC;
   WRITELN( '***Personnes dans le système***'):
   WRITELN;
   FOR Person := Employee TO Customer DO
     WITH People[Person] DO
        BEGIN
           WRITELN( Name, ' possède un solde de $',
                    Balance, '.');
           WRITELN;
         END; {with}
END.   {People}