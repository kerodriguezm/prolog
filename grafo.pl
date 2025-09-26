% conexions con costo
conexion(a,b,7).
conexion(f,a,8).
conexion(d,h,4).
conexion(h,f,9).
conexion(i,f,11).
conexion(f,g,10).
conexion(d,i,2).

% Regla para verificar si existe conexión directa
tieneArista(X) :- conexion(X,_,_).
llegar(Inicio,Destino,Int,Costo):-
    conexion(Inicio,Int,C1) , conexion(Int,Destino,C2), Costo is C1+C2.

% Regla recursividad
camino(X,Y) :- conexion(X,Y,_).
camino(X,Y) :- conexion(X,Z,_) , camino(Z,Y).
