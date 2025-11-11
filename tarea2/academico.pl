% Tarea 2 - Problema 2: Base de Datos Académica
% Gabriel Seijas 19-00036
% CI-3661 Laboratorio de Lenguajes de Programación I


% Base de Conocimiento

% dicta(Profesor, Materia)abr
dicta(leonardo, ci3661).
dicta(maria, ci3725).
dicta(pedro, ci2691).

% cursa(Estudiante, Materia)
cursa(ana, ci3661).
cursa(ana, ci3725).
cursa(juan, ci3661).
cursa(elena, ci2691).
cursa(elena, ci3725).

% nota(Estudiante, Materia, Nota)
nota(ana, ci3661, 88).
nota(ana, ci3725, 70).
nota(juan, ci3661, 40).
nota(elena, ci2691, 51).



% Predicados a Implementar

% 1. profesor_de(Prof, Est):
profesor_de(Prof, Est) :-
    dicta(Prof, Mat),
    cursa(Est, Mat).

% 2. aprobado(Est, Mat):
aprobado(Est, Mat) :-
    nota(Est, Mat, Nota),
    Nota >= 50.

% 3. aplazado(Est):
aplazado(Est) :-
    nota(Est, _, Nota),
    Nota < 50.

% 4. cursando_sin_nota(Est, Mat):
cursando_sin_nota(Est, Mat) :-
    cursa(Est, Mat),
    \+ nota(Est, Mat, _).