% Find possible horizontal moves.
possible(X,Y,XX,Y) :-
    number(X,Y,N), area(XX,Y,A), X != XX.

% Find possible vertical moves.
possible(X,Y,X,YY) :
    number(X,Y,N), area(X,YY,A), Y != YY.

% Move each number to exactly one gray cell.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :-
    number(X,Y,N).

#show target/4.
