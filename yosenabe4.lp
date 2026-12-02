% Possible horizontal destinations.
possible(X,Y,XX,Y) :-
    number(X,Y,N), area(XX,Y,A).

% Possible vertical destinations.
possible(X,Y,X,YY) :-
    number(X,Y,N), area(X,YY,A).

% Each number has exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :-
    number(X,Y,N).

% Every gray area must receive a number.
region(A) :- area(X,Y,A).

occupied(A) :-
    target(X,Y,XX,YY), area(XX,YY,A).

:- region(A), not occupied(A).

% Identify cells along horizontal paths.
path(X,Y,C,Y) :-
    target(X,Y,XX,Y), cell(C,Y),
    C >= X, C <= XX.

path(X,Y,C,Y) :-
    target(X,Y,XX,Y), cell(C,Y),
    C >= XX, C <= X.

% Identify cells along vertical paths.
path(X,Y,X,C) :-
    target(X,Y,X,YY), cell(X,C),
    C >= Y, C <= YY.

path(X,Y,X,C) :-
    target(X,Y,X,YY), cell(X,C),
    C >= YY, C <= Y.

% Prevent different paths from sharing a cell.
:- path(X,Y,C,R), path(U,V,C,R), X != U.
:- path(X,Y,C,R), path(U,V,C,R), Y != V.

% Calculate the total of each gray area.
total(A,S) :-
    region(A),
    S = #sum { N,X,Y : number(X,Y,N),
        target(X,Y,XX,YY), area(XX,YY,A) }.

% The total must match the specified goal.
:- goal(A,G), total(A,S), S != G.

#show target/4.
