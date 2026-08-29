-module(serverid).
-export([nuevoNombre/1, quienEs/1, listadeIds/0, iniciar/0, finalizar/0]).
-export([init_server/0]).

-include ("servid.hrl").


iniciar() ->
    register(servidor_ids, spawn(?MODULE, init_server, [])),
    ok.


nuevoNombre(Nombre) ->
    servidor_ids ! #req_nombre{nombre = Nombre, pid = self()},
    receive
        #res_id{id = Id} -> Id 
    end.

quienEs(Id) ->
    servidor_ids ! #req_id{id = Id, pid = self()},
    receive
        #res_nombre{nombre = Nombre} -> Nombre;
        no_encontrado -> no_encontrado
    end.

listadeIds() ->
    servidor_ids ! #req_lista{pid = self()},
    receive
        #res_lista{lista = Lista} -> Lista
    end.

finalizar() ->
    servidor_ids ! {finalizar, self()},
    receive 
        ok -> ok
    end.


init_server() ->
    MapaVacio = maps:new(),
    loop(MapaVacio, 1).

loop(Mapa, NextId) ->
    receive
        #req_nombre{nombre = Nombre, pid = Pid} ->
            NuevoMapa = maps:put(NextId, Nombre, Mapa),
            Pid ! #res_id{id = NextId},
            loop(NuevoMapa, NextId + 1);
        #req_id{id = Id, pid = Pid} ->
            case maps:find(Id, Mapa) of
                {ok, Nombre} -> Pid ! #res_nombre{nombre = Nombre};
                error        -> Pid ! no_encontrado
            end,
            loop(Mapa, NextId + 1);
        #req_lista{pid = Pid} -> 
            Pid ! #res_lista{lista = maps:to_list(Mapa)},
            loop(Mapa, NextId + 1);
        {finalizar, Pid} ->
            Pid ! ok
    end.