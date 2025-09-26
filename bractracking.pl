% Conexiones directas (grafo no ponderado)
connected(d,h).
connected(h,f).
connected(f,a).
connected(a,b).
connected(f,g).
connected(g,f).

% Reglas para determinar si existe un camino
path(X,Y) :- connected(X,Y).
path(X,Y) :- connected(X,Z), path(Z,Y).