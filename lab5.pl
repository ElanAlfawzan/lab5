/*
---------- Queries and Expected Answers ----------

1. father

?- father(homer, bart).
true.

?- father(marge, bart).
false.


2. mother

?- mother(marge, lisa).
true.

?- mother(selma, ling).
true.


3. son

?- son(bart, homer).
true.

?- son(lisa, homer).
false.


4. daughter

?- daughter(lisa, marge).
true.

?- daughter(ling, selma).
true.


5. brother

?- brother(herb, homer).
true.

?- brother(bart, lisa).
true.


6. sister

?- sister(lisa, bart).
true.

?- sister(patty, marge).
true.


7. grandfather

?- grandfather(abraham, bart).
true.

?- grandfather(clancy, ling).
true.


8. aunt

?- aunt(patty, bart).
true.

?- aunt(marge, ling).
true.


9. uncle

?- uncle(herb, lisa).
true.

?- uncle(homer, ling).
false.


10. cousin

?- cousin(bart, ling).
true.

?- cousin(lisa, ling).
true.


11. ancestor

?- ancestor(abraham, homer).
true.

?- ancestor(abraham, maggie).
true.

*/
