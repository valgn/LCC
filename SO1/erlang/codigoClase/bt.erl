-module(bt).

-export([crear_arbol/0, inorder/1]).

-record(node, {valor, izq = nil, der = nil}).

crear_arbol() ->
    #node{
        valor = 50,
        izq = #node{
            valor = 30,
            izq = #node{valor = 20},
            der = #node{valor = 40}
        },
        der = #node{
            valor = 90,
            izq = nil,
            der = #node{valor = 100}
        }
    }.

inorder(nil) ->
    [];
inorder(#node{valor = V, izq = I, der = D}) ->
    inorder(I) ++ [V] ++ inorder(D).

    