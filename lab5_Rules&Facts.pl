% Lab 05   Task 1

% ---------- Facts ----------
male(abraham).
male(clancy).
male(herb).
male(homer).
male(bart).

female(mona).
female(jackie).
female(marge).
female(patty).
female(selma).
female(lisa).
female(maggie).
female(ling).

parent(abraham, herb).
parent(abraham, homer).
parent(mona, herb).
parent(mona, homer).
parent(clancy, marge).
parent(clancy, patty).
parent(clancy, selma).
parent(jackie, marge).
parent(jackie, patty).
parent(jackie, selma).
parent(homer, bart).
parent(homer, lisa).
parent(homer, maggie).
parent(marge, bart).
parent(marge, lisa).
parent(marge, maggie).
parent(selma, ling).

% ---------- Rules ----------
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).

% Siblings share at least one parent and are different people.
brother(X, Y) :- male(X), parent(P, X), parent(P, Y), X \= Y.
sister(X, Y) :- female(X), parent(P, X), parent(P, Y), X \= Y.

grandfather(X, Y) :- father(X, P), parent(P, Y).

% Aunt/uncle means a sister/brother of a parent.
aunt(X, Y) :- sister(X, P), parent(P, Y).
uncle(X, Y) :- brother(X, P), parent(P, Y).

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    parent(G, P1),
    parent(G, P2),
    P1 \= P2,
    X \= Y.

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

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
