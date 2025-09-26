# Parcial Prolog – Ejercicios en SWI-Prolog

Este repositorio contiene los ejercicios desarrollados en Prolog como parte del parcial de la asignatura de **Sistemas Expertos**.  
Cada ejercicio se implementa en un archivo `.pl` y puede ser probado directamente en el intérprete de SWI-Prolog.

---

## 📌 Ejercicio 1 – Relaciones familiares

Este ejercicio muestra cómo representar **relaciones familiares** en Prolog usando hechos (`progenitor/2`) y cómo deducir relaciones más complejas como abuelos y bisabuelos mediante reglas.

```prolog
% Base de conocimiento
progenitor(clara,pedro).
progenitor(pedro,jose).
progenitor(ana,clara).
progenitor(jose,clara).

abuelo(X,Y) :- progenitor(X,Z), progenitor(Z,Y).
bisabuelo(X,Y) :- progenitor(X,Z), abuelo(Z,Y).
```

**Consulta:**
```prolog
?- abuelo(pedro,clara).
```
**Resultado:**
```
false.
```

**Consulta:**
```prolog
?- abuelo(clara,jose).
```
**Resultado:**
```
false.
```

**Consulta:**
```prolog
?- bisabuelo(ana,jose).
```
**Resultado:**
```
true.
```

La regla abuelo/2 establece que alguien es abuelo si es progenitor de una persona que, a su vez, es progenitor de otra. La regla bisabuelo/2 amplía este razonamiento un nivel más, uniendo tres generaciones.

Las consultas muestran cómo Prolog responde dependiendo de si existe o no un encadenamiento válido de progenitores en la base de conocimiento. Por eso algunas consultas devuelven false (cuando no hay evidencia en los hechos) y otras true (cuando la relación se cumple).

En conclusión, este ejercicio evidencia la potencia de Prolog para inferir conocimiento a partir de reglas lógicas, permitiendo deducir relaciones no explícitas a partir de datos simples.

---
## 📌 Ejercicio 2 – Grafos en Prolog (con recursividad)

![Diagrama del grafo](diagrama.png)
Se representa un **grafo dirigido con costos** usando hechos `conexion/3`.  
Incluye reglas para verificar aristas, calcular costos intermedios y buscar caminos recursivos.

```prolog
% Conexiones con costo
conexion(a,b,7).
conexion(f,a,8).
conexion(d,h,4).
conexion(h,f,9).
conexion(i,f,11).
conexion(f,g,10).
conexion(d,i,2).

% Regla: verificar si un nodo tiene aristas
tieneArista(X) :- conexion(X,_,_).

% Regla: llegar de un nodo a otro pasando por un intermedio
llegar(Inicio,Destino,Intermedio,Costo) :-
    conexion(Inicio,Intermedio,C1),
    conexion(Intermedio,Destino,C2),
    Costo is C1 + C2.

% Regla recursiva: existe camino entre X e Y
camino(X,Y) :- conexion(X,Y,_).
camino(X,Y) :- conexion(X,Z,_), camino(Z,Y).
```

**Consulta:**
```prolog
?- conexion(a,i,_).
```
**Resultado:**
```
false.
```

**Consulta:**
```prolog
?- conexion(f,X,Costo).
```
**Resultado:**
```
X = a, Costo = 8 ;
X = g, Costo = 10.
```

**Consulta:**
```prolog
?- tieneArista(f).
```
**Resultado:**
```
true.
```

**Consulta:**
```prolog
?- tieneArista(c).
```
**Resultado:**
```
false.
```

**Consulta:**
```prolog
?- llegar(d,i,f,Costo).
```
**Resultado:**
```
Costo = 13.
```

**Consulta:**
```prolog
?- camino(d,g).
```
**Resultado:**
```
true.
```

**Consulta:**
```prolog
?- camino(a,i).
```
**Resultado:**
```
false.
```
Las consultas muestran distintos escenarios:
	•	Algunas devuelven false porque no existe ninguna relación definida en la base de conocimiento (por ejemplo, de a a i).
	•	Otras consultas confirman conexiones directas y muestran los costos asociados (por ejemplo, f está conectado con a y g).
	•	El uso de camino/2 con recursividad permite descubrir trayectorias más largas, como que desde d se puede llegar a g pasando por h y f.

En conjunto, este ejercicio ejemplifica cómo Prolog no solo puede almacenar relaciones, sino también razonar de manera declarativa sobre grafos, encontrando rutas y evaluando condiciones sin necesidad de algoritmos imperativos tradicionales.
---

## 📌 Ejercicio 3 – Backtracking en grafos

Este ejercicio proviene del **Video 8 de Backtracking** y muestra cómo Prolog aplica recursividad y backtracking para explorar rutas en un grafo **sin costos**.  

```prolog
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
```

**Consulta:**
```prolog
?- path(d,g).
```
**Resultado:**
```
true.   % porque existe el camino d → h → f → g
```

si existe una conexión de X a Z, y además existe un camino de Z a Y, entonces hay un camino de X a Y. Esta construcción permite que el intérprete de Prolog utilice su mecanismo de backtracking para explorar todas las rutas posibles en el grafo.

Las consultas realizadas muestran cómo Prolog responde:
	•	Cuando se pregunta si existe un camino entre d y g, el sistema devuelve true porque puede construir la ruta d → h → f → g.
	•	En cambio, cuando se consulta si hay un camino entre a y h, devuelve false, ya que no existe ninguna secuencia de conexiones que lo haga posible con la base de conocimiento definida.

En conclusión, este ejercicio ilustra cómo Prolog maneja el backtracking de manera automática: prueba primero las conexiones directas, y si no las encuentra, retrocede (backtrack) para evaluar conexiones alternativas a través de otros nodos. Esto permite explorar caminos en grafos de manera declarativa, sin necesidad de algoritmos imperativos explícitos.

## 📌 Ejercicio 4 – gauss

El objetivo de este ejercicio es implementar la serie de Gauss en Prolog utilizando un caso base y una cláusula recursiva. La idea es calcular la suma de los primeros N números naturales (1 + 2 + 3 + … + N).

```prolog
% Caso base
suma(0,0).

% Regla recursiva
suma(N,R) :-
    A is N-1,
    suma(A,Ra),
    R is N + Ra.
```
**Consulta:**
```prolog
?- suma(4,Resultado).
```
**Resultado:**
```prolog
Resultado = 10.
```

**Consulta:**
```prolog
?- suma(8,Resultado).
```
**Resultado:**
```prolog
Resultado = 36.
```

**proceso:**
Este programa define el cálculo de la suma de forma recursiva:
	•	El caso base indica que la suma de 0 es 0.
	•	La regla recursiva indica que la suma de N es N más la suma de los números anteriores (N-1).

Cuando se consulta, por ejemplo, suma(4,R), Prolog construye un árbol de resolución SLD:
	1.	Llama a suma(4,R).
	2.	Lo transforma en R = 4 + Ra, con la submeta suma(3,Ra).
	3.	Repite el proceso hasta llegar al caso base suma(0,0).
	4.	Luego, en la evaluación hacia atrás, calcula:
	•	Ra3 = 1
	•	Ra2 = 3
	•	Ra = 6
	•	R = 10.

De forma análoga, para suma(8,R) se concluye que R = 36.

Este ejercicio ejemplifica cómo Prolog puede resolver problemas matemáticos recursivos de manera declarativa. La combinación del caso base y la expansión recursiva junto con la resolución hacia atrás (backtracking) permite que el intérprete construya y evalúe paso a paso la solución, sin necesidad de escribir un algoritmo iterativo tradicional.

## 🚀 Ejecución

1. Instalar [SWI-Prolog](https://www.swi-prolog.org/).  
2. Abrir la consola y cargar el archivo deseado:
    ```prolog
    ?- consult('<archivo>.pl').
    ```
3. Ejecutar las consultas de prueba incluidas en cada archivo.

---

## 📚 Autor

- **Kevin Aimar Rodríguez Mancipe**  
  Ingeniería de Sistemas – ETITC  
  Bogotá D.C., Colombia
