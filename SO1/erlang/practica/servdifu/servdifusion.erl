-module(servdifusion).
-include("difusion.hrl").
-export([init/0, server_logic/1]).
-export([suscribir/0, mensaje/1, desuscribir/0, terminar/0]).

init() ->
    Set = sets:new(),
    register(serverdifu, spawn(?MODULE, server_logic, [Set])),
    ok.

server_logic(Set) ->
    receive
        #suscribirse{pid = Pid} ->
            S2 = sets:add_element(Pid, Set),
            server_logic(S2);
        #mensaje{pid = _, mensaje = Msj} ->
            lists:foreach(fun(Pid) -> Pid ! Msj end, sets:to_list(Set)),
            server_logic(Set);
        #desuscribirse{pid = Pid} ->
            S2 = sets:del_element(Pid, Set),
            server_logic(S2);
        finalizar -> ok
    end.


suscribir() ->
    serverdifu ! #suscribirse{pid = self()}.

mensaje(Mensaje) ->
    serverdifu ! #mensaje{pid = self(), mensaje = Mensaje}.

desuscribir() ->
    serverdifu ! #desuscribirse{pid = self()}.
terminar() ->
    serverdifu ! finalizar.