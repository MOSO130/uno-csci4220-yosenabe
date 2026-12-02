% Four possible movement directions.
direction(1,0).
direction(-1,0).
direction(0,1).
direction(0,-1).

% Find cells reachable in a straight line.
reachable(X,Y,XX,YY,DX,DY) :-
    number(X,Y,N),
    direction(DX,DY),
    XX = X+DX, YY = Y+DY,
    cell(XX,YY).

reachable(X,Y,XX+DX,YY+DY,DX,DY) :-
    reachable(X,Y,XX,YY,DX,DY),
    cell(XX+DX,YY+DY).

% Find the first cell of a destination area.
possible(X,Y,XX,YY) :-
    reachable(X,Y,XX,YY,DX,DY),
    area(XX,YY,A),
    not area(XX-DX,YY-DY,A).

% Move each number to exactly one destination.
1 { target(X,Y,XX,YY) : possible(X,Y,XX,YY) } 1 :-
    number(X,Y,N).

#show target/4.
