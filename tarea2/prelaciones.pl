% Tarea 2 - Problema 1: El Árbol de Prelaciones (5 pts)
% Gabriel Seijas 19-00036
% CI-3661 Laboratorio de Lenguajes de Programación I


% prela(Materia, Prelacion) significa: "Materia requiere a Prelacion"

prela(ci3661, ci2691). % ci3661 requiere ci2691 
prela(ci2691, ci2525). % ci2691 requiere ci2525 
prela(ci3641, ci2691). % ci3641 requiere ci2691 
prela(ci3725, ci3641). % ci3725 requiere ci3641 
prela(ci3825, ci3725). % ci3825 requiere ci3725 
prela(ci2525, ma1111). % ci2525 requiere ma1111 



% Predicados a Implementar

% 1. prelacion directa Es verdadero si A es una prelación directa de B (B requiere A directamente).

prelacion_directa(A, B) :-
    prela(B, A).

% 2. prelacion total Es verdadero si A es una prelación de B, directa o indirecta (recursivamente). 
% llama al auxiliar para iniciar la búsqueda anti-ciclos.

prelacion_total(A, B) :-
    % Iniciamos el camino con la materia B, para saber que ya la hemos visitado.
    prelacion_total_aux(A, B, [B]).





% PREDICADO AUXILIAR: prelacion_total_aux(Prelacion, MateriaActual, CaminoVisitado)

% CASO BASE (Directa): La Prelación A se encontró como un requisito directo de la MateriaActual.

prelacion_total_aux(A, MateriaActual, _) :-
    prela(MateriaActual, A). % MateriaActual requiere a A directamente.


% CASO RECURSIVO (Indirecta): La MateriaActual requiere C, y C no está en el camino visitado.

prelacion_total_aux(A, MateriaActual, Camino) :-
    prela(MateriaActual, C),     % MateriaActual requiere C
    \+ member(C, Camino),        % Chequeamos por si hay ciclos usando member/2 que es nativo de Prolog

    % Continuar la búsqueda recursivamente, añadiendo C al frente del Camino.
    prelacion_total_aux(A, C, [C|Camino]).
