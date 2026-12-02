% Possible horizontal destinations.
possible(X,Y,XX,Y) :-
    number(X,Y,N), area(XX,Y,A).

% Possible vertical destinations.
possible(X,Y,X,YY) :-
    number(X,Y,N), area(X,YY,A).

% Each number must have exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :-
    number(X,Y,N).

#show target/4.
