hombre(tomas).
hombre(jose).
hombre(jaime).

mujer(clara).
mujer(isabel).
mujer(ana).
mujer(patricia).

progenitor(clara, jose).
progenitor(tomas, jose).
progenitor(tomas, isabel).
progenitor(jose, ana).
progenitor(jose, patricia).
progenitor(patricia, jaime).

es_madre(X) :- mujer(X), progenitor(X,_).
es_padre(X) :- hombre(X), progenitor(X,_).
es_hijo(X) :- hombre(X), progenitor(_,X).
hermana_de(X,Y) :- mujer(X), progenitor(Z,X), progenitor(Z,Y), dif(X,Y).
abuelo_de(X,Y):- hombre(X), progenitor(X,Z), progenitor(Z,Y).
abuela_de(X,Y) :- mujer(X), progenitor(X,Z), progenitor(Z,Y).
hermanos(X,Y) :- progenitor(Z,X), progenitor(Z,Y), dif(X,Y).
tia(X,Y) :- mujer(X), progenitor(Z,Y), hermana_de(X,Z), dif(X,Z).