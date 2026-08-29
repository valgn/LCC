-module(clientesdifu).
-include("difusion.hrl").
-export([iniciar/1, loope/1]).

loope(Nombre) ->
    receive
        Msg ->
            io:format("~p recibio: ~p~n", [Nombre, Msg]),
            loope(Nombre)
    end.

iniciar(Nombre) ->
    spawn(fun() -> loope(Nombre) end).
